"""PC-only tests. Local TCP fixture never contacts a board or writes an SD card."""
from concurrent.futures import ThreadPoolExecutor
import hashlib
import hmac
import io
import os
from pathlib import Path
import socket
import stat
import struct
from tempfile import TemporaryDirectory
import time
import unittest
from unittest.mock import patch
from zipfile import ZipFile, ZipInfo

from PIL import Image
import transfer as tx

MD = Path(os.environ.get('ZGX_MD_PACKAGE', 'fixtures/MD-ROM1-v8-with-cover.zip'))
RAW = (b'{ "format":"AX7020-v1", "id":"GB_EXTRA","name":"Extra",'
       b'"loader":"gb","extension":".gb","firmware":"builtin" }\r\n')
CAT = (b'ZGC1\nGB\t2\tGame Boy\t.gb\t2097152\tlegacy\n'
       b'GB_EXTRA\t2\tExtra\t.gb\t2097152\tlegacy\n'
       b'MD\t5\tMega Drive\t.md,.gen,.bin\t4194816\tmd-rom1\n')
HOST='127.0.0.1'
PIN='1234567890'


def artwork(format='PNG',size=(200,300)):
    stream=io.BytesIO()
    Image.new('RGB',size,(50,80,110)).save(stream,format)
    return stream.getvalue()


class Imports(unittest.TestCase):
    def setUp(self):
        temp=TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root=Path(temp.name)
        self.folder=self.root/'cores'/'GB_EXTRA'
        self.folder.mkdir(parents=True)
        (self.folder/'core.json').write_bytes(RAW)

    def archive(self,files):
        path=self.root/'one.zip'
        with ZipFile(path,'w') as z:
            for name,payload in files:z.writestr(name,payload)
        return path

    def test_theme_defaults(self):
        from types import SimpleNamespace
        import core_themes as ct
        entries=[SimpleNamespace(id=k) for k in (*ct.DEFAULT,'EXTRA','EXP')]
        self.assertEqual(len(set(ct.recommendations(entries).values())),15)
        assigned=ct.recommendations(entries,{'MD':ct.DEFAULT['GB']})
        self.assertEqual(len(set(assigned.values())),15)
        self.assertEqual(assigned['MD'],ct.DEFAULT['GB'])
        for key,index in assigned.items():
            data=ct.render_cover(key,index)
            self.assertEqual(tx.core_cover(data),data)
            self.assertEqual(len(data),378198)

    def test_cps_reports(self):
        bad=self.archive([('cps15.bin',b'raw'),('identity.txt',b'test')])
        with self.assertRaisesRegex(ValueError,'板测包'):
            tx.read_core_package(bad)

    def test_mapping(self):
        pkg=tx.read_core_package(self.root)
        self.assertEqual((pkg.id,pkg.manifest,pkg.binary,pkg.cover),('GB_EXTRA',RAW,b'',b''))
        self.assertEqual(pkg,tx.read_core_package(self.folder))
        self.assertEqual(pkg,tx.read_core_package(self.archive([('core.json',RAW)])))

    def test_reject_invalid(self):
        link=ZipInfo('core.bin')
        link.external_attr=(stat.S_IFLNK|0o777)<<16
        for name,data in [('../bad',b'x'),('/abs',b''),('C:/bad',b''),
                          ('CORE.JSON',RAW),('backup/core.json',RAW),('core.sig',bytes(64)),
                          (link,b'x'),('cover.bmp',bytes(54)),('cover.bmp',bytes(3145783))]:
            with self.subTest(name=name), self.assertRaises(ValueError):
                tx.read_core_package(self.archive([('core.json',RAW),(name,data)]))
        # zipfile normalizes backslashes on Windows. Inject one into both headers.
        path=self.archive([('core.json',RAW),('a/b',b'')])
        path.write_bytes(path.read_bytes().replace(b'a/b',b'a\\b'))
        with self.assertRaises(ValueError):tx.read_core_package(path)
        for bad in (RAW.replace(b'GB_EXTRA',b'GB'),RAW.replace(b'GB_EXTRA',b'lower'),
                    RAW.replace(b'builtin',b'core.bin'),RAW+b' '*2048,
                    RAW.replace(b'"id"',b'"id":"FAKE","id"')):
            with self.assertRaises(ValueError):tx.read_core_package(self.archive([('core.json',bad)]))

    def test_artwork(self):
        bmp=artwork('BMP',(1024,1024))
        self.assertEqual(tx.core_cover(bmp),bmp)
        for pic in (artwork(),artwork('BMP',(1025,300)),artwork('JPEG')):
            data=tx.core_cover(pic)
            self.assertEqual(struct.unpack_from('<IIiiHHI',data,10),(54,40,403,312,1,24,0))
            self.assertEqual(len(data),378198)
        with self.assertRaises(OSError):tx.core_cover(b'not art')

    def receive(self,listener,expected,error):
        def mac(data):return hmac.digest(PIN.encode(),data,'sha256')
        for op,ident,parts in expected:
            conn,_=listener.accept()
            with conn:
                conn.settimeout(5)
                challenge=b'ZGX1'+os.urandom(28)
                conn.sendall(challenge)
                header=tx.exact(conn,148)
                tag=tx.exact(conn,32)
                self.assertEqual(tag,mac(challenge+header))
                args=struct.unpack('!4sB3x32sIII',header[:52])
                self.assertEqual(args[:2],(b'ZGX1',op))
                self.assertEqual(args[2].rstrip(b'\0'),ident.encode())
                self.assertEqual(args[3:],tuple(map(len,parts)) if parts else (0,0,0))
                def reply(msg):
                    raw=msg.ljust(16,b'\0')
                    conn.sendall(raw+mac(tag+raw))
                if error:
                    reply(error)
                    return
                if op==10:
                    self.assertEqual(header[52:],bytes(96))
                    reply(b'CORES')
                    body=struct.pack('!I',len(CAT))+CAT
                    conn.sendall(body+mac(tag+hashlib.sha256(body).digest()))
                else:
                    reply(b'READY')
                    for i,part in enumerate(parts):
                        self.assertEqual(header[52+32*i:84+32*i],hashlib.sha256(part).digest())
                        self.assertTrue(tx.exact(conn,len(part))==part)
                reply(b'OK')

    def exchange(self,op,ident,parts,send,error=None):
        with socket.socket() as listener, ThreadPoolExecutor(1) as pool:
            listener.bind((HOST,0))
            listener.listen()
            listener.settimeout(5)
            requests=[(op,ident,parts),(10,'ZGC1-MULTI',())]
            task=pool.submit(self.receive,listener,requests,error)
            seen=[]
            try:
                entries=send(listener.getsockname()[1],seen.append)
            finally:
                task.result(timeout=8)
            self.assertEqual(entries,tx.parse_cores(CAT))
            self.assertEqual(seen[-1],100)
            self.assertEqual(seen,sorted(seen))

    def test_install_and_covers(self):
        self.exchange(12,'GB_EXTRA',(RAW,b'',b''),
                      lambda port,cb:tx.send_core_package(HOST,PIN,self.root,False,cb,port))
        pic=artwork()
        for ident in ('GB','GB_EXTRA'):
            self.exchange(14,ident,(tx.core_cover(pic),b'',b''),
                          lambda port,cb:tx.send_core_cover(HOST,PIN,ident,pic,cb,port))

    @unittest.skipUnless(MD.is_file(),'MD example not available')
    def test_md_update(self):
        with ZipFile(MD) as z:
            manifest,image,sig,cover=[z.read('cores/MD/'+n) for n in ('core.json','core.bin','core.sig','cover.bmp')]
        pkg=tx.read_core_package(MD)
        self.assertEqual((len(pkg.binary),pkg.loader),(4045628,'md-rom1-v8'))
        self.exchange(13,'MD',(manifest,image+sig,cover),
                      lambda port,cb:tx.send_core_package(HOST,PIN,pkg,True,cb,port))

    def test_refusal_and_refresh_failure(self):
        for code,message in tx.CORE_ERRORS.items():
            with self.subTest(code=code), self.assertRaises(ValueError) as ctx:
                self.exchange(12,'GB_EXTRA',(RAW,b'',b''),
                              lambda port,cb:tx.send_core_package(HOST,PIN,self.root,False,cb,port),code.encode())
            self.assertEqual(str(ctx.exception),message)
        with patch.object(tx,'_exchange',side_effect=[None,TimeoutError('超时')]) as exchange:
            with self.assertRaisesRegex(tx.CatalogRefreshError,'已确认写入'):
                tx.send_core_package(HOST,PIN,self.root)
            self.assertEqual([c.args[2] for c in exchange.call_args_list],[12,10])

    @unittest.skipUnless(os.name=='nt','Windows only')
    def test_controls(self):
        import sender
        app=sender.Sender()
        app.withdraw()
        self.addCleanup(app.destroy)
        entries=tx.parse_cores(CAT)
        app.apply_catalog(entries[:1])
        def wait():
            deadline=time.monotonic()+4
            while app.busy and time.monotonic()<deadline:
                app.update()
                time.sleep(.02)
            self.assertFalse(app.busy)
        with patch.object(app,'confirm_core',return_value=False),patch.object(sender,'send_core_package') as send:
            app.prepare_package(self.root,False)
            send.assert_not_called()
        with patch.object(app,'confirm_core',return_value=True), \
                patch.object(sender,'send_core_package',return_value=entries) as send, \
                patch.object(sender.messagebox,'showwarning') as warn:
            app.prepare_package(self.root,True)
            send.assert_not_called()
            app.import_files([self.root])
            wait()
            self.assertEqual(app.selected_core().id,'GB_EXTRA')
            self.assertEqual(app.catalog,entries)
            app.prepare_package(self.root,False)
            self.assertEqual(warn.call_count,2)
            app.prepare_package(self.root,True)
            wait()
            self.assertEqual([c.args[3] for c in send.call_args_list],[False,True])
            pic=self.root/'test.png'
            pic.write_bytes(artwork())
            app.core_choice.current(0)
            with patch.object(sender.filedialog,'askopenfilename',return_value=str(pic)), \
                    patch.object(sender,'send_core_cover',return_value=entries) as change:
                app.change_cover()
                wait()
                self.assertEqual(change.call_args.args[2:4],('GB',tx.core_cover(pic)))
        import core_themes as themes
        app.core_choice.current(2)
        def choose_first(dialog):
            tiles=dialog.winfo_children()[-1].winfo_children()
            self.assertEqual(len(tiles),len(themes.NAMES))
            tiles[0].invoke()
        with patch.object(app,'wait_dialog',side_effect=choose_first), \
                patch.object(app,'confirm_core',return_value=True), \
                patch.object(sender,'send_core_cover',return_value=entries) as send_art:
            app.theme_gallery()
            wait()
            self.assertEqual(app.theme_choices,{'MD':0})
            self.assertEqual(send_art.call_args.args[3],themes.render_cover('MD',0))
        with patch.object(sender,'list_cores',return_value=None):
            app.refresh_cores()
            wait()
            self.assertIsNone(app.selected_core())
            self.assertIn('旧版',app.conn.cget('text'))


if __name__=='__main__':
    unittest.main(verbosity=2)

