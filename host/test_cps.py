"""PC regressions, without any board traffic or packaged game data."""
import hashlib
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase, main
from unittest.mock import patch
from zipfile import ZipFile

import transfer as tx


def row(ident):
    return f'{ident}\t5\tArcade {ident}\t.rom\t33554432\t{ident.lower()}-tv11d\n'.encode()


IDS=('CPS1','CPS15','CPS2')
CAT=b'ZGC1\nSMS\t5\tMaster System\t.sms,.bin\t16777728\tlegacy\n'+b''.join(map(row,IDS))


class CpsTransfers(TestCase):
    def setUp(self):
        tmp=TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.folder=Path(tmp.name)
        self.cores=tx.parse_cores(CAT)

    def test_limits_and_abi(self):
        for ident in IDS:
            raw=row(ident)
            for before,after in [(b'33554432',b'33554433'),(b'.rom',b'.sms'),
                                 (b'\t5\t',b'\t6\t'),(b'tv11d',b'tv11c'),
                                 (ident.encode()+b'\t5',b'OTHER\t5')]:
                with self.assertRaises(ValueError):
                    tx.parse_cores(b'ZGC1\n'+raw.replace(before,after))
        with self.assertRaises(ValueError):
            tx.parse_cores(CAT.replace(b'16777728',b'33554432'))

    def test_wrong_core_and_changed_file(self):
        p=self.folder/'test.rom'
        p.write_bytes(b'synthetic')
        with self.assertRaises(ValueError):tx.inspect(p,catalog=self.cores)
        with patch.dict(tx.CPS_IMAGES,{hashlib.sha256(p.read_bytes()).hexdigest():'CPS15'}):
            with self.assertRaisesRegex(ValueError,'CPS15'):tx.inspect(p,self.cores[1],self.cores)
            with self.assertRaisesRegex(ValueError,'安装'):tx.inspect(p,catalog=self.cores[:2])
            g=tx.inspect(p,catalog=self.cores)
            self.assertEqual(g.directory,'games/CPS15/')
            p.write_bytes(b'changed')
            with self.assertRaises(ValueError):tx.payload(g)

    def test_token_and_routes(self):
        for ident in IDS:
            data=b'local test '+ident.encode()
            archive=self.folder/(ident+'.zip')
            with ZipFile(archive,'w') as z:z.writestr('nested/Title.ROM',data)
            with patch.dict(tx.CPS_IMAGES,{hashlib.sha256(data).hexdigest():ident}):
                item=tx.inspect(archive,catalog=self.cores)
                self.assertEqual(item.target,f'/mnt/sd/games/{ident}/Title.rom')
                with patch.object(tx,'_exchange') as wire:
                    tx.send_game('127.0.0.1','1234567890',item)
                    args=wire.call_args.args
                    self.assertEqual((args[2],args[4][0],args[-1]),
                                     (11,data,hashlib.sha256(row(ident).rstrip()).digest()))

    def test_new_set_metadata(self):
        self.assertTrue(tx.CPS_EXTRA)
        for digest,(ident,stem,title) in tx.CPS_EXTRA.items():
            self.assertEqual(len(bytes.fromhex(digest)),32)
            self.assertEqual(tx.CPS_IMAGES[digest],ident)
            self.assertIn(ident,IDS)
            tx.validate_name(title)
        content=b'test local content'
        h=hashlib.sha256(content).hexdigest()
        rom=self.folder/'testset.rom'
        rom.write_bytes(content)
        with patch.dict(tx.CPS_IMAGES,{h:'CPS15'}),patch.dict(tx.CPS_EXTRA,{h:('CPS15','testset','Sample Game')}):
            game=tx.inspect(rom,catalog=self.cores)
            self.assertEqual(game.target,'/mnt/sd/games/CPS15/Sample Game.rom')
            custom=rom.rename(self.folder/'Custom.rom')
            self.assertEqual(tx.inspect(custom,catalog=self.cores).name,'Custom.rom')

    def test_packages(self):
        for ident in IDS:
            meta=dict(format='AX7020-v1',id=ident,extension='.rom',name=ident,
                      firmware='core.bin',loader=ident.lower()+'-tv11d')
            manifest=self.folder/'core.json'
            manifest.write_bytes(json.dumps(meta).encode()+b'\n')
            (self.folder/'core.bin').write_bytes(bytes(4045564))
            (self.folder/'core.sig').write_bytes(bytes(64))
            self.assertEqual(tx.read_core_package(self.folder).manifest,manifest.read_bytes())
            for key,value in [('id','OTHER'),('loader','linear-v1'),('extension','.bin')]:
                manifest.write_text(json.dumps({**meta,key:value}))
                with self.assertRaises(ValueError):tx.read_core_package(self.folder)

    def test_cps2_hi64(self):
        hi_row=b'CPS2\t5\tArcade CPS2\t.rom\t67108864\tcps2-hi64\n'
        hi_cat=b'ZGC1\nSMS\t5\tMaster System\t.sms,.bin\t16777728\tlegacy\n'+row('CPS1')+row('CPS15')+hi_row
        hi_cores=tx.parse_cores(hi_cat)
        self.assertEqual(hi_cores[3].limit,67108864)
        self.assertEqual(hi_cores[3].abi,'cps2-hi64')
        for bad in [b'CPS2\t5\tArcade CPS2\t.rom\t33554432\tcps2-hi64\n',
                    b'CPS2\t5\tArcade CPS2\t.rom\t67108864\tcps2-tv11d\n',
                    b'CPS1\t5\tArcade CPS1\t.rom\t67108864\tcps2-hi64\n',
                    b'CPS15\t5\tArcade CPS15\t.rom\t67108864\tcps15-tv11d\n']:
            with self.assertRaises(ValueError):
                tx.parse_cores(b'ZGC1\n'+bad)
        meta=dict(format='AX7020-v1',id='CPS2',extension='.rom',name='CPS-2',
                  firmware='core.bin',loader='cps2-hi64')
        manifest=self.folder/'core.json'
        manifest.write_bytes(json.dumps(meta).encode()+b'\n')
        (self.folder/'core.bin').write_bytes(bytes(4045564))
        (self.folder/'core.sig').write_bytes(bytes(64))
        self.assertEqual(tx.read_core_package(self.folder).loader,'cps2-hi64')
        manifest.write_text(json.dumps({**meta,'id':'CPS1'}))
        with self.assertRaises(ValueError):tx.read_core_package(self.folder)
        big=self.folder/'big.rom'
        with big.open('wb') as f:f.truncate((33<<20))
        with self.assertRaisesRegex(ValueError,'32 MiB'):tx.inspect(big,catalog=self.cores)
        with self.assertRaisesRegex(ValueError,'无法核验'):tx.inspect(big,catalog=hi_cores)


if __name__=='__main__':main()
