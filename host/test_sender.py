"""Run from ax7020. Set ZGX_TEST_PORT to include the ARM loopback fixture."""
import os
from pathlib import Path
import struct
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
from zipfile import ZipFile

import transfer as tx

HOST='127.0.0.1'
CODE='0123456789'
PORT=int(os.environ.get('ZGX_TEST_PORT',0))
V6=Path(os.environ.get('ZGX_V6_FIRMWARE','fixtures/AX7020-v6.zfw'))

class Files(unittest.TestCase):
    def setUp(self):
        td=TemporaryDirectory()
        self.addCleanup(td.cleanup)
        self.root=Path(td.name)

    def local(self,name):
        path=self.root/name
        path.write_bytes(b'NES\x1a'+bytes(4096))
        return path

    def test_sega_extensions(self):
        for ext in ("gg","sg"):
            game=self.local("Test."+ext.upper())
            archive=self.root/(ext+".zip")
            with ZipFile(archive,"w") as z:z.write(game,"inside/"+game.name)
            for path in (game,archive):
                item=tx.inspect(path)
                self.assertEqual(item.core,5)
                self.assertEqual(item.target,"/mnt/sd/games/SMS/Test."+ext)

    def test_gbc_protocol(self):
        game=self.local("Color.gbc")
        with ZipFile(self.root/"color.zip","w") as z:z.write(game,"inside/Color.GBC")
        for path in (game, self.root/"color.zip"):
            item=tx.inspect(path)
            self.assertEqual(item.target,"/mnt/sd/games/GBC/Color.gbc")
            with patch.object(tx,"_exchange") as exchange:
                tx.send_game(HOST,CODE,item)
                self.assertEqual(exchange.call_args.args[2],9)
        with patch.object(tx,"_exchange") as exchange:
            tx.send_game(HOST,CODE,tx.Firmware(1,b"",b""))
            self.assertEqual(exchange.call_args.args[2],7)

    def test_names_and_covers(self):
        p=self.local('中文.nes')
        g=tx.inspect(p)
        self.assertTrue(g.name.isascii())
        self.assertEqual(len(tx.payload(g)[1]),96054)
        self.assertEqual(len(list(self.root.iterdir())),1)
        tx.Image.new('RGB',(300,400)).save(p.with_suffix('.jpg'))
        self.assertEqual(tx.inspect(p).cover,p.with_suffix('.jpg'))
        with ZipFile(self.root/'one.zip','w') as z:z.write(p,'inside/One.gba')
        self.assertEqual(tx.inspect(self.root/'one.zip').target,'/mnt/sd/games/GBA/One.gba')
        ambiguous=self.local('Maybe.bin')
        with self.assertRaises(ValueError):tx.inspect(ambiguous)
        self.assertEqual(tx.inspect(ambiguous,5).target,'/mnt/sd/games/SMS/Maybe.bin')

    def test_invalid_records(self):
        for data in (b'\x00',struct.pack('!BQB',1,0,2)+b'..',struct.pack('!BQB',0,1,4)+b'a'):
            with self.assertRaises(ValueError):tx.parse_listing(data)
        for path in ('/absolute','games/../x','games//x','games\\GB','\0'):
            with self.assertRaises(ValueError):tx.list_sd(HOST,CODE,path)

    def test_legacy_and_untrusted_list(self):
        class Peer:
            def __init__(self,legacy):
                self.legacy=legacy
                self.buf=b'ZGX1'+bytes(28)
            def __enter__(self):return self
            def __exit__(self,*args):pass
            def settimeout(self,n):pass
            def recv(self,n):
                part=self.buf[:min(n,5)]
                self.buf=self.buf[len(part):]
                return part
            def sendall(self,packet):
                if not packet:return
                def response(status):
                    raw=status.ljust(16,b'\0')
                    return raw+tx.hmac.digest(CODE.encode(),packet[-32:]+raw,'sha256')
                if self.legacy:self.buf=response(b'BAD')
                else:self.buf=response(b'READY')+response(b'LIST')+bytes(36)
        with patch.object(tx.socket,'create_connection',return_value=Peer(True)):
            with self.assertRaises(tx.ListingUnavailable):tx.list_sd(HOST,CODE)
        with patch.object(tx.socket,'create_connection',return_value=Peer(False)):
            with self.assertRaisesRegex(ValueError,'目录校验失败'):tx.list_sd(HOST,CODE)

    @unittest.skipUnless(sys.platform=='win32','Windows file lists')
    def test_explorer(self):
        import ctypes as ct
        import sender
        import windows_files as wf
        app=sender.Sender()
        app.withdraw()
        self.addCleanup(app.destroy)
        a=self.local('中文 文件.nes')
        b=self.local('Example.gba')
        raw=struct.pack('<IiiII',20,0,0,0,1)+(str(a)+'\0'+str(b)+'\0\0').encode('utf-16le')
        alloc=wf.api(ct.windll.kernel32,'GlobalAlloc',ct.c_void_p,ct.c_uint,ct.c_size_t)
        handle=alloc(0,len(raw))
        self.assertTrue(handle)
        ct.memmove(handle,raw,len(raw))
        # Send a native drop to the app only. DragFinish frees the handle.
        hwnd=wf.ancestor(app.winfo_id(),2)
        send=wf.api(wf.user,'SendMessageW',wf.LRESULT,wf.win.HWND,wf.win.UINT,wf.win.WPARAM,wf.win.LPARAM)
        send(hwnd,wf.WM_DROPFILES,handle,0)
        app.update()
        self.assertEqual([g.path for g in app.jobs.values()],[a,b])
        c=self.local('Next.gb')
        clip=ct.create_string_buffer(raw[:20]+(str(b)+'\0'+str(c)+'\0\0').encode('utf-16le'))
        with patch.object(wf,'available',return_value=True),patch.object(wf,'open_clip',return_value=True), \
             patch.object(wf,'get_clip',return_value=ct.addressof(clip)),patch.object(wf,'close_clip') as close:
            self.assertEqual(app.paste(),'break')
            close.assert_called_once()
        self.assertEqual([g.path for g in app.jobs.values()],[a,b,c])
        self.assertIn('FilePaste',app.pin.bindtags())
        with patch.object(app,'upgrade') as upgrade,patch.object(sender.messagebox,'showwarning') as warn:
            app.import_files([a,V6])
            warn.assert_called_once()
            upgrade.assert_not_called()
            app.import_files([V6])
            upgrade.assert_called_once_with(V6)
        app.show_card('',[tx.CardEntry('?????.jpg',False,10),tx.CardEntry('?????.jpg',False,20),
                          tx.CardEntry('???',True,0),tx.CardEntry('???',True,0)])
        rows=app.card.get_children()
        self.assertEqual(len(rows),4)
        self.assertEqual(app.card.set(rows[0],'file'),'?????.jpg')
        self.assertFalse(app.card.tag_has('folder',rows[-1]))
        app.show_card('games',[tx.CardEntry('GB',True,0)])
        app.card.focus('GB')
        with patch.object(app,'browse') as browse:
            event=sender.tk.Event()
            event.type=sender.tk.EventType.KeyPress
            app.open_folder(event)
            browse.assert_called_once_with('games/GB')
        app.pin.insert(0,'1')
        self.assertEqual(app.card.get_children(),())

    @unittest.skipUnless(PORT,'requires the legacy ARM loopback receiver')
    def test_arm_loopback(self):
        def listing(path=''):
            return {e.name:e for e in tx.list_sd(HOST,CODE,path,PORT)}
        tx.send_game(HOST,CODE,None,port=PORT)
        with self.assertRaisesRegex(ValueError,'配对码'):tx.list_sd(HOST,'0000000000',port=PORT)
        root=listing()
        self.assertEqual(root['large'].size,3000000000)
        self.assertNotIn('link',root)
        self.assertNotIn('.hidden',root)
        self.assertIn('示例.txt',listing('中文'))
        self.assertEqual(listing('games/GB'),{})
        for path in (b'link',b'../',b'/etc',b'games/..',b'a\0b'):
            with self.assertRaisesRegex(ValueError,'目录不可访问'):
                tx._exchange(HOST,CODE,8,'',(path,b'',b''),None,PORT)
        for ext,folder,art in [('nes','','icons'),('gb','games/GB','covers/GB'),('gbc','games/GBC','covers/GBC'),
                               ('gba','games/GBA','covers/GBA'),('sms','games/SMS','covers/SMS'),
                               ('sfc','games/SNES','covers/SNES'),('neo','assets/NEOGEO','covers/NeoGeo')]:
            local=self.local('Example-aes.'+ext)
            if ext=='sms':
                local.write_bytes(bytes(8192-16)+b'TMR SEGA'+bytes(7)+b'@')
            g=tx.inspect(local)
            tx.send_game(HOST,CODE,g,port=PORT)
            self.assertEqual(listing(folder)[g.name].size,g.path.stat().st_size)
            self.assertEqual(listing(art)['Example-aes.bmp'].size,96054)
            self.assertIn('Example-aes.bmp',listing('fpgaer-linux/art6/'+art))
            with self.assertRaisesRegex(ValueError,'同名'):tx.send_game(HOST,CODE,g,port=PORT)
        for ext,data in [('gg',bytes(8192-16)+b'TMR SEGA'+bytes(7)+b'\x60'),
                         ('sg',bytes(24576))]:
            local=self.local('Probe-'+ext+'.'+ext)
            local.write_bytes(data)
            g=tx.inspect(local)
            tx.send_game(HOST,CODE,g,port=PORT)
            self.assertEqual(listing('games/SMS')[g.name].size,len(data))
        fw=tx.read_firmware(V6)
        self.assertEqual(fw.version,6)
        bad=tx.Firmware(6,fw.manifest[:64]+bytes(64),fw.image)
        with self.assertRaisesRegex(ValueError,'签名'):tx.send_game(HOST,CODE,bad,port=PORT)
        tx.send_game(HOST,CODE,fw,port=PORT)

if __name__=='__main__':unittest.main(verbosity=2)

