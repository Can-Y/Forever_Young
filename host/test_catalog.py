"""Run with ZGX_TEST_PORT for a real receiver, otherwise exercise the client."""
import hashlib
import os
import tempfile
from pathlib import Path
from unittest import TestCase, main, skipUnless
from unittest.mock import patch
import transfer as t

GB=b'GB\t2\tGame Boy\t.gb\t2097152\tlegacy'
EXTRA=b'GB_EXTRA\t2\tGB Extra\t.gb\t2097152\tlegacy'
LINEAR=b'NEW\t5\tNew system\t.rom\t16777216\tlinear-v1'
DATA=b'ZGC1\n'+b'\n'.join((GB,EXTRA,LINEAR))+b'\n'

class Catalog(TestCase):
    def test_target(self):
        entries=t.parse_cores(DATA)
        with tempfile.TemporaryDirectory() as td:
            f=Path(td)/'Test.gb'
            f.write_bytes(bytes(32768))
            self.assertEqual(t.inspect(f,catalog=entries).target,'/mnt/sd/games/GB/Test.gb')
            item=t.inspect(f,entries[1],entries)
            self.assertEqual(item.target,'/mnt/sd/games/GB_EXTRA/Test.gb')
            self.assertEqual(item.destination.token,hashlib.sha256(EXTRA).digest())
            with self.assertRaises(ValueError):t.check_destination(item,entries[:1])
            with self.assertRaises(ValueError):t.inspect(f,entries[2],entries)
            f=f.with_suffix('.rom')
            f.write_bytes(bytes(8192))
            self.assertEqual(t.inspect(f,catalog=entries).destination.id,'NEW')
            self.assertEqual(len(t.payload(t.inspect(f,entries[2],entries))[0]),8192)
            with self.assertRaises(ValueError):t.inspect(f,catalog=entries[:2])

    @skipUnless(os.getenv('ZGX_SEGA') and os.getenv('ZGX_TEST_PORT'),'start Sega receiver')
    def test_sega_catalog(self):
        host,pin,port='127.0.0.1','0123456789',int(os.environ['ZGX_TEST_PORT'])
        entries=t.list_cores(host,pin,port)
        self.assertEqual(entries[4].extensions,('.sms','.gg','.sg','.bin'))
        self.assertEqual(entries[4].title,'SMS/GG/SG-1000')
        self.assertFalse({'GG','SG-1000'} & {e.id for e in entries})
        with tempfile.TemporaryDirectory() as td:
            for ext,ident,data in [('gg','GG',bytes(8176)+b'TMR SEGA'+bytes(7)+b'\x6a'),
                                   ('sg','SG-1000',bytes(16384))]:
                path=Path(td)/('Shared.'+ext)
                path.write_bytes(data)
                game=t.inspect(path,catalog=entries)
                self.assertEqual(game.destination.id,'SMS')
                offline=t.inspect(path)
                t.check_destination(offline,entries)
                self.assertEqual(offline.target,game.target)
                self.assertEqual(game.target,f'/mnt/sd/games/{ident}/Shared.{ext}')
                t.send_game(host,pin,game,port=port)
                for folder,filename in [('games',game.name),('covers','Shared.bmp'),
                                        ('fpgaer-linux/art6/covers','Shared.bmp')]:
                    self.assertIn(filename,[e.name for e in t.list_sd(host,pin,folder+'/'+ident,port)])
            self.assertFalse(t.list_sd(host,pin,'games/SMS',port))

    def test_queued_sega_files(self):
        entries=t.parse_cores(b'ZGC1\nSMS\t5\tMaster System\t.sms,.bin\t16777728\tlegacy\n'
                              b'GG\t5\tGame Gear\t.gg\t16777728\tlegacy\n'
                              b'SG-1000\t5\tSG-1000\t.sg\t49664\tlegacy\n')
        with tempfile.TemporaryDirectory() as td:
            for ext,ident in (('gg','GG'),('sg','SG-1000')):
                path=Path(td)/('Example.'+ext)
                path.write_bytes(bytes(8192))
                game=t.inspect(path)
                t.check_destination(game,entries)
                self.assertEqual(game.target,f'/mnt/sd/games/{ident}/Example.{ext}')
                with self.assertRaises(ValueError):t.check_destination(game,entries[:1])

    def test_md_rom1(self):
        row=b'MD\t5\tMega Drive\t.md,.gen,.bin\t4194816\tmd-rom1'
        entries=t.parse_cores(DATA+row+b'\n')
        with tempfile.TemporaryDirectory() as td:
            for ext in ('.md','.GEN','.bin'):
                game=Path(td)/('Palette'+ext)
                game.write_bytes(bytes(8192))
                item=t.inspect(game,entries[-1],entries)
                self.assertEqual(item.target,'/mnt/sd/games/MD/Palette'+ext.lower())
                if ext!='.bin': self.assertEqual(t.inspect(game,catalog=entries).destination.id,'MD')
            with self.assertRaises(ValueError):t.inspect(game,catalog=entries)
            with self.assertRaises(ValueError):t.parse_cores(DATA+row.replace(b'MD\t',b'BAD\t')+b'\n')

    def test_invalid(self):
        for data in (b'',DATA+GB+b'\n',DATA.replace(b'GB_EXTRA',b'../X'),
                     DATA.replace(b'.gb',b'/gb'),DATA.replace(b'2097152',b'-1')):
            with self.assertRaises(ValueError):t.parse_cores(data)

    def test_fallback(self):
        with patch.object(t,'_exchange',side_effect=t.ListingUnavailable('old')):
            self.assertIsNone(t.list_cores('127.0.0.1','0123456789'))
        with patch.object(t,'_exchange',side_effect=ValueError('auth')):
            with self.assertRaises(ValueError):t.list_cores('127.0.0.1','0123456789')

    @skipUnless(os.name=='nt','Windows GUI')
    def test_gui(self):
        from sender import Sender
        app=Sender()
        app.withdraw()
        self.addCleanup(app.destroy)
        entries=t.parse_cores(DATA)
        app.apply_catalog(entries)
        self.assertEqual(len(app.kind['values']),4)
        app.kind.current(2)
        with tempfile.TemporaryDirectory() as td:
            f=Path(td)/'Test.gb'
            f.write_bytes(bytes(32768))
            app.import_files([f])
            self.assertEqual(next(iter(app.jobs.values())).directory,'games/GB_EXTRA/')
            app.apply_catalog(entries[::-1])
            self.assertEqual(app.catalog[app.kind.current()-1].id,'GB_EXTRA')
            app.forget_card()
            self.assertIsNone(app.catalog)
            self.assertEqual(app.kind.current(),0)

    def test_loopback(self):
        if not os.getenv('ZGX_TEST_PORT'):self.skipTest('start receiver')
        host,pin,port='127.0.0.1','0123456789',int(os.environ['ZGX_TEST_PORT'])
        entries=t.list_cores(host,pin,port)
        if os.getenv('ZGX_LEGACY'):
            self.assertIsNone(entries)
            return
        self.assertEqual([e.id for e in entries][:6],['NES','GB','GBA','SNES','SMS','NEOGEO'])
        self.assertEqual(entries[-1].id,'GB_EXTRA')
        with tempfile.TemporaryDirectory() as td:
            f=Path(td)/'New.gb'
            f.write_bytes(bytes(32768))
            game=t.inspect(f,entries[-1],entries)
            with self.assertRaisesRegex(ValueError,'核心'):
                t._exchange(host,pin,11,game.name,t.payload(game),lambda x:None,port,bytes(32))
            t.send_game(host,pin,game,port=port)
            for path,name in [('games/GB_EXTRA','New.gb'),('covers/GB_EXTRA','New.bmp'),
                              ('fpgaer-linux/art6/covers/GB_EXTRA','New.bmp')]:
                self.assertIn(name,[i.name for i in t.list_sd(host,pin,path,port)])
            self.assertNotIn('New.gb',[i.name for i in t.list_sd(host,pin,'games/GB',port)])
            with self.assertRaisesRegex(ValueError,'同名'):t.send_game(host,pin,game,port=port)

if __name__=='__main__':main()
