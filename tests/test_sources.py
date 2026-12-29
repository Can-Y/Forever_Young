"""Checks for the public snapshot. No FPGA or game media are required."""
from pathlib import Path
import csv
import hashlib
import json
import re
import sys
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'ps'))
from images import convert, identify, SIZE


class Sources(unittest.TestCase):
    def test_design_inventory(self):
        with (ROOT / 'docs/migration-signoff.csv').open(encoding='utf-8-sig') as f:
            report = list(csv.DictReader(f))
        self.assertEqual({p.parent.name for p in ROOT.glob('projects/*/system_project.tcl')},
                         {r['design'].lower() for r in report})
        self.assertEqual(len(report), 21)
        for row in report:
            self.assertEqual(row['status'], 'verified')
            self.assertGreaterEqual(min(float(row['setup_ns']), float(row['hold_ns'])), 0)

    def test_v28_menu_pins(self):
        baseline = json.loads((ROOT / 'docs/v28.json').read_text())
        self.assertEqual(baseline['version'], 28)
        ps = ROOT / 'ps'
        self.assertIn(baseline['arm_sha256'], (ps / 'build.py').read_text())
        pins = baseline['cores']
        triples = re.findall(r'\{(0x[^{}]+)\}', (ps / 'threecore_abi32_images.h').read_text())
        self.assertEqual(len(triples), 3)
        flags = (ps / 'flags.txt').read_text()
        for i, core in enumerate(('nes', 'gb', 'gba', 'snes', 'sms', 'neogeo', 'gbc')):
            if i < 3:
                raw = triples[i]
            else:
                macro = 'NEO' if core == 'neogeo' else core.upper()
                raw = re.search(r'-DAX7020_' + macro + r'_IMAGE=\{([^}]+)\}', flags)[1]
            digest = bytes(int(x, 16) for x in raw.split(',') if x)
            self.assertEqual(digest.hex(), pins[core]['sha256'])
            self.assertIn(pins[core]['usr_access'].lower(), (ps / 'tv21/config/audio9_config.h').read_text())

    def test_psx_identity(self):
        with (ROOT / 'docs/migration-signoff.csv').open(encoding='utf-8-sig') as f:
            row, = (r for r in csv.DictReader(f) if r['design'] == 'PSX')
        path = ROOT / 'ps/ax7z020_linux/menu/k02'
        pin = re.search(r'k02_pl_sha\[32\]=\{([^}]+)\}', (path / 'k02_pins.h').read_text())[1]
        self.assertEqual(bytes(map(int, pin.split(','))).hex(), row['pcap_SHA256'])
        self.assertIn('0x' + row['stamp'].lower() + 'u', (path / 'k02.h').read_text())
        self.assertIn('weave24.h', (path / 'psx_present.c').read_text(encoding='utf-8'))

    def test_public_key_pair(self):
        text = (ROOT / 'ps/ax7z020_linux/menu/release_key.h').read_text()
        pk = bytes(map(int, re.search(r'\{([^}]+)\}', text)[1].split(',')))
        self.assertEqual(len(pk), 32)
        self.assertIn(pk.hex(), (ROOT / 'host/release_key.py').read_text())

    def test_portability(self):
        forbidden = re.compile(rb'(?i)(?:[a-z]:[/\\](?:\d+_\w+|users)[/\\]|/mnt/[a-z]/\d+_\w+|-----BEGIN (?:RSA |OPENSSH |EC )?PRIVATE KEY-----)')
        for folder in ('library', 'projects', 'ps', 'host', 'scripts'):
            for file in (ROOT / folder).rglob('*'):
                if file.is_file() and '__pycache__' not in file.parts and 'fixtures' not in file.parts:
                    self.assertIsNone(forbidden.search(file.read_bytes()), str(file))

    def test_source_boundary(self):
        inputs = json.loads((ROOT / 'docs/local-inputs.json').read_text())
        for name in inputs:
            self.assertFalse((ROOT / name).exists(), name)
        self.assertIn('library/rtl/snes/v9_bd.v', inputs)
        self.assertEqual(len(inputs), 43)

    def test_cache_and_input_pipeline(self):
        pins = json.loads((ROOT / 'docs/v28.json').read_text())
        cache = ROOT / 'library/rtl/neogeo/neo_machine_reader.sv'
        self.assertEqual(hashlib.sha256(cache.read_bytes()).hexdigest(), pins['reader_sha256'])
        self.assertIn('lines[0:4095]', cache.read_text())
        self.assertIn('0x' + pins['cores']['neogeo']['usr_access'].lower() + 'u',
                      (ROOT / 'ps/ax7z020_linux/menu/resident_neogeo.inc').read_text(encoding='utf8'))
        port = ROOT / 'ps/ax7z020_linux/port'
        self.assertIn('game_consume27', (port / 'bridge.inc').read_text(encoding='utf8'))
        self.assertIn('SYN_REPORT', (port / 'usb_pad_evdev.c').read_text(encoding='utf8'))
        self.assertIn('push27', (port / 'usb_pad_evdev.c').read_text(encoding='utf8'))
        for f in (ROOT / 'ps').rglob('*'):
            if f.suffix in {'.c', '.h', '.inc'}:
                code = f.read_bytes()
                for marker in (b'P26_' + b'TEST', b'dual.' + b'test', b'replay' + b'26'):
                    self.assertNotIn(marker, code, f.name)

    def test_ngp_microcode(self):
        data = (ROOT / 'library/data/common/900h.uc').read_bytes()
        self.assertEqual(hashlib.sha256(data).hexdigest(),
                         '0d73a0c1e94c9275956032d1d07fcc037deef24eb8a68edc831a438b611e292d')
        for core in ('ngp', 'ngpc'):
            manifest = (ROOT / 'projects' / core / 'system_project.tcl').read_text()
            self.assertIn('ngp_microcode.tcl', manifest)

    def test_batch_preflight(self):
        with tempfile.TemporaryDirectory() as d:
            (Path(d) / 'snes').mkdir()
            cmd = [sys.executable, '-B', str(ROOT / 'build.py'), 'project', 'all', '--out', d]
            result = subprocess.run(cmd, capture_output=True)
            self.assertEqual(result.returncode, 2)
            self.assertIn(b'snes exists', result.stderr)
            self.assertEqual([f.name for f in Path(d).iterdir()], ['snes'])

    def test_bit_conversion(self):
        # Synthetic framing only. This buffer is never written to hardware.
        raw = bytearray(SIZE)
        raw[48:60] = bytes.fromhex('aa9955663001a00112345678')
        with tempfile.TemporaryDirectory() as d:
            f = Path(d) / 'fixture.bit'
            f.write_bytes(b'7z020e' + SIZE.to_bytes(4, 'big') + raw)
            data, digest, stamp = convert(f)
            self.assertEqual(stamp, 0x12345678)
            self.assertEqual(data[48:60].hex(), '665599aa01a0013078563412')
            self.assertEqual(digest, hashlib.sha256(data).digest())
            with self.assertRaises(ValueError):
                identify(data[:-4])
            with self.assertRaises(ValueError):
                identify(bytes(SIZE))


if __name__ == '__main__':
    unittest.main()
