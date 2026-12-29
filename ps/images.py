"""Convert an AX7020 .bit to a Linux FPGA manager image and bind local builds."""
import hashlib
from pathlib import Path
import re
import sys

SLOTS = ('nes', 'gb', 'gba', 'snes', 'sms', 'neogeo', 'gbc')
SIZE = 4045564


def identify(data):
    if len(data) != SIZE or data[48:52] != bytes.fromhex('665599aa'):
        raise ValueError('Expected an uncompressed XC7Z020 FPGA manager image')
    pos = data.find(bytes.fromhex('01a00130'), 52, 4092)
    if pos < 0 or pos % 4:
        raise ValueError('Missing USR_ACCESS write')
    stamp = int.from_bytes(data[pos + 4:pos + 8], 'little')
    if not stamp:
        raise ValueError('Empty USR_ACCESS')
    return hashlib.sha256(data).digest(), stamp


def convert(bit):
    raw = bit.read_bytes()
    header, payload = raw[:-SIZE], raw[-SIZE:]
    if not header.endswith(b'e' + SIZE.to_bytes(4, 'big')) or b'7z020' not in header:
        raise ValueError(f'Unexpected bitstream header or payload size: {bit}')
    data = bytearray(SIZE)
    for i in range(4):
        data[i::4] = payload[3-i::4]
    digest, stamp = identify(data)
    return data, digest, stamp


def replace(path, pattern, value):
    text, hits = re.subn(pattern, value, path.read_text(encoding='utf-8'), flags=re.M)
    if hits != 1:
        raise ValueError(f'Expected one match for {pattern} in {path}, got {hits}')
    path.write_text(text, encoding='utf-8')


def bind(tree, directory):
    """Only modify the temporary source tree. Existing public keys stay intact."""
    info = {name: identify((directory / (name + '.bin')).read_bytes()) for name in SLOTS}
    if len({tag for digest, tag in info.values()}) != len(info):
        raise ValueError('Each backend needs a distinct USR_ACCESS value')

    def array(name):
        return '{' + ','.join(str(x) for x in info[name][0]) + '}'

    def tag(name):
        return f'0x{info[name][1]:08x}'

    config = tree / 'tv21/config/audio9_config.h'
    replace(config, r'^#define A9_STAMPS .*', '#define A9_STAMPS {0,' +
            ','.join(tag(name) + 'u' for name in SLOTS) + '}')
    replace(config, r'^#define IO36_SMS_STAMP .*', '#define IO36_SMS_STAMP ' + tag('sms') + 'u')
    (tree / 'threecore_abi32_images.h').write_text(
        'static const uint8_t resident_hashes[3][32]={\n' +
        ',\n'.join(array(k) for k in SLOTS[:3]) + '\n};\n')
    flags = tree / 'flags.txt'
    for name, macro in [('sms', 'SMS'), ('gbc', 'GBC'), ('snes', 'SNES'), ('neogeo', 'NEO')]:
        prefix = f'-DAX7020_{macro}_IMAGE='
        replace(flags, '^' + prefix + '.*', prefix + array(name))
    replace(flags, r'^-DAX7020_GBC_STAMP=.*', '-DAX7020_GBC_STAMP=' + tag('gbc'))
    menu = tree / 'ax7z020_linux/menu'
    replace(menu / 'resident_neogeo.inc', r'^#define AES_STAMP .*',
            '#define AES_STAMP ' + tag('neogeo') + 'u')
    psx = directory / 'psx.bin'
    if psx.is_file():
        info['psx'] = identify(psx.read_bytes())
        replace(menu / 'k02/k02.h', r'^#define K02_STAMP .*',
                '#define K02_STAMP ' + tag('psx') + 'u')
        prefix = 'static const uint8_t k02_pl_sha[32]='
        replace(menu / 'k02/k02_pins.h', '^' + re.escape(prefix) + '.*', prefix + array('psx') + ';')
    # The external packages are signed separately. Only their expected
    # USR_ACCESS IDs are compiled into the menu.
    for core, reference in [('ngp', '4b051201'), ('ngpc', '4b051301'), ('gng', '474e0801')]:
        candidate = directory / (core + '.bin')
        if candidate.is_file():
            _, stamp = identify(candidate.read_bytes())
            driver = 'resident_sms.inc' if core == 'gng' else 'resident_ngp.inc'
            for path in (menu / driver, tree / 'ax7z020_linux/port/core_packages.c'):
                replace(path, '0x' + reference + 'u', f'0x{stamp:08x}u')
    if info['gba'][1] != 0xc634d016:
        replace(config, r'^#define A9_BOOT_GBA .*', '#define A9_BOOT_GBA 0xc634d016u')
    return {name: digest for name, (digest, stamp) in info.items()}


if __name__ == '__main__':
    if len(sys.argv) != 3:
        raise SystemExit('Usage: python ps/images.py input.bit output.bin')
    data, digest, stamp = convert(Path(sys.argv[1]))
    dest = Path(sys.argv[2])
    dest.parent.mkdir(parents=True, exist_ok=True)
    with dest.open('xb') as stream:
        stream.write(data)
    print(f'{dest}  SHA256={digest.hex()}  USR_ACCESS=0x{stamp:08x}')
