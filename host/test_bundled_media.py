"""Regression tests for v22/v23 discovery and cartridge transfers."""
import hashlib
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
from zipfile import ZipFile

import transfer as tx

# Captured on v22 before the v23 OTA. No pairing material.
ROWS = b"""ZGC1
NES	1	NES	.nes	1311248	legacy
GB	2	Game Boy	.gb	2097152	legacy
GBA	3	Game Boy Advance	.gba	33554432	legacy
SNES	4	Super Nintendo	.sfc,.smc	8389120	legacy
SMS	5	SMS/GG/SG-1000	.sms,.gg,.sg,.bin	16777728	legacy
NEOGEO	6	Neo Geo	.neo	100663296	legacy
GBC	7	Game Boy Color	.gbc	2097152	legacy
A2600	5	Atari 2600	.a26	16777216	linear-v1
A5200	5	Atari 5200	.a52	16777216	linear-v1
A7800	5	Atari 7800	.a78	16777216	linear-v1
CPS1	5	CPS-1	.rom	33554432	cps1-tv11d
CPS15	5	CPS-1.5	.rom	33554432	cps15-tv11d
CPS2	5	CPS-2	.rom	67108864	cps2-hi64
FDS	1	Famicom Disk System	.fds	1311248	legacy
GNG	5	JT GNG	.rom	393216	gng-k08
LYNX	5	Atari Lynx	.lnx	16777216	linear-v1
MD	5	Mega Drive	.md,.gen,.bin	4194816	md-rom1
NGP	5	Neo Geo Pocket	.ngp	4194304	ngp-tv11
NGPC	5	Neo Geo Pocket Color	.ngc,.ngpc	4194304	ngpc-tv11
PCE	5	PC Engine / TurboGrafx-16	.pce	16777216	linear-v1
SGX	5	PC Engine SuperGrafx	.sgx	16777216	linear-v1
WS	5	WonderSwan / Color	.ws,.wsc	16777216	linear-v1
PSX	5	PlayStation (PSX)	.cue	4096	psx-r5c
"""


class TestMedia(unittest.TestCase):
    def setUp(self):
        self.catalog=tx.parse_cores(ROWS)
        self.targets={d.id:d for d in self.catalog}
        temp=TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root=Path(temp.name)

    def test_catalog(self):
        self.assertEqual(len(self.catalog),23)
        for row,d in zip(ROWS.splitlines()[1:],self.catalog):
            self.assertEqual(hashlib.sha256(row).digest(),d.token)
        for key,other in ((b'.ngc,.ngpc',b'.ngc,.exe'),(b'.ws,.wsc',b'.ws,.bin'),
                          (b'psx-r5c',b'legacy'),(b'gng-k08',b'linear-v1')):
            with self.assertRaises(ValueError):tx.parse_cores(ROWS.replace(key,other))

    def test_special_routes(self):
        for system,suffix in [('PSX','.cue'),('PSX','.bin'),('GNG','.rom'),('FDS','.fds')]:
            p=self.root/('test'+suffix)
            p.write_bytes(b'test')
            with self.assertRaisesRegex(ValueError,system):
                tx.inspect(p,self.targets[system],self.catalog)

    def test_cartridge_routes(self):
        data=bytearray(524288)
        data[30]=32
        data[0x1fff]=0xe0
        data[-2:]=(sum(data[:-2])%65536).to_bytes(2,'little')
        for ext,ident in [('ws','WS'),('wsc','WS'),('ngc','NGPC'),('ngpc','NGPC'),
                          ('ngp','NGP'),('lnx','LYNX'),('sgx','SGX')]:
            path=self.root/('test.'+ext)
            path.write_bytes(data)
            item=tx.inspect(path,catalog=self.catalog)
            self.assertEqual(item.target,'/mnt/sd/games/'+ident+'/test.'+('ngc' if ext=='ngpc' else ext))
            with patch.object(tx,'_exchange') as send:
                tx.send_game('127.0.0.1','1234567890',item)
                args=send.call_args.args
                self.assertEqual(args[2],11)
                self.assertTrue(args[4][0]==data)
                self.assertEqual(args[-1],self.targets[ident].token)

    def test_atari_zip_expansion(self):
        raw=bytes(4094)+b'\x00\x90'
        path=self.root/'test.zip'
        with ZipFile(path,'w') as z:z.writestr('Game.a52',raw)
        item=tx.inspect(path,catalog=self.catalog)
        self.assertEqual(item.directory,'games/A5200/')
        self.assertTrue(tx.payload(item)[0]==raw*8)

    def test_reject_bad_ws(self):
        path=self.root/'test.wsc'
        path.write_bytes(b'x'*65536)
        with self.assertRaisesRegex(ValueError,'WS'):
            tx.payload(tx.inspect(path,catalog=self.catalog))


if __name__=='__main__':unittest.main()
