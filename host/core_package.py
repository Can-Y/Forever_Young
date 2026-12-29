"""Create a new AX7020 package in an offline SD staging tree."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct

EXTENSIONS = {'nes': ('.nes',), 'gb': ('.gb',), 'gbc': ('.gbc',),
              'snes': ('.sfc', '.smc'), 'sms': ('.sms', '.bin', '.gg', '.sg')}
RESERVED = {'NES', 'GB', 'GBA', 'GBC', 'SNES', 'SMS', 'NEOGEO'}


def read_system_cover(path):
    """Match the TV menu's bounded uncompressed BGR24 reader."""
    if not path.is_file() or path.stat().st_size>54+1024*1024*3:
        raise ValueError('Invalid cover size')
    data=path.read_bytes()
    if len(data)<54 or data[:2]!=b'BM':
        raise ValueError('Expected a BMP system cover')
    offset,dib,w,h,planes,bits,compression=struct.unpack_from('<IIiiHHI',data,10)
    if ((offset,dib,planes,bits,compression)!=(54,40,1,24,0) or
            not 1<=w<=1024 or not 1<=abs(h)<=1024 or len(data)!=54+((w*3+3)&~3)*abs(h)):
        raise ValueError('Expected a 24-bit uncompressed BMP up to 1024x1024')
    return data


def create_package(root, ident, name, loader, extension, *, name_cn=None, cover=None,
                   image=None, base=None, sign=None):
    if not re.fullmatch('[A-Z0-9][A-Z0-9_-]{0,23}', ident) or ident in RESERVED:
        raise ValueError('Expected a new uppercase package ID of 1 to 24 characters')
    if loader in ('md-rom1','md-rom1-v8'):
        if not image or ident!='MD' or extension!='.md':
            raise ValueError('md-rom1 requires a signed MD image and .md as the primary suffix')
    elif loader=='atari-v1':
        if not image or ident!='ATARI' or extension!='.a26':
            raise ValueError('atari-v1 requires an ATARI image with .a26 as primary suffix')
    elif loader=='linear-v1':
        if not image or not re.fullmatch(r'\.[a-z0-9]{2,3}',extension):
            raise ValueError('linear-v1 requires a signed image and a 2-3 character suffix')
    elif extension not in EXTENSIONS.get(loader, ()):
        raise ValueError('Unsupported loader or extension')
    meta = dict(format='AX7020-v1', id=ident, name=name, loader=loader,
                extension=extension, firmware='core.bin' if image else 'builtin')
    if name_cn is not None:
        meta['name_cn'] = name_cn
    for label, size in ((name, 64), (name_cn or name, 96)):
        if not label or len(label.encode()) > size or any(c in '"\\' or ord(c)<32 for c in label):
            raise ValueError('Invalid title or title too long')
    if name_cn == '' or not name.isascii() or not name.isprintable():
        raise ValueError('Use ASCII for name and a non-empty localized title for name_cn')
    raw = (json.dumps(meta, ensure_ascii=False, indent=2)+'\n').encode()
    if image is not None:
        if not sign or not base or len(base)!=32:
            raise ValueError('A PL image requires the base digest and release signer')
        data = image.read_bytes()
        stamp = data.find(bytes.fromhex('01a00130'),52,4096)
        if (len(data)!=4045564 or data[48:52]!=bytes.fromhex('665599aa')
                or stamp<0 or stamp%4 or stamp+8>4096 or data[stamp+4:stamp+8]==bytes(4)):
            raise ValueError('Expected an AX7020 FPGA manager binary with USR_ACCESS')
        signature = sign(b'FZCORE02'+base+hashlib.sha256(data).digest()+raw)
        if len(signature)!=64:
            raise ValueError('Expected a 64-byte Ed25519 signature')
    elif base is not None or sign is not None:
        raise ValueError('Only an external image uses a base digest and signer')
    art=read_system_cover(cover) if cover is not None else None
    dest = root/'cores'/ident
    dest.mkdir(parents=True, exist_ok=False)
    for sub in ('games','covers'):
        (root/sub/ident).mkdir(parents=True,exist_ok=True)
    if image is not None:
        (dest/'core.bin').write_bytes(data)
        (dest/'core.sig').write_bytes(signature)
    if art is not None:
        (dest/'cover.bmp').write_bytes(art)
    # The scanner ignores partial staging trees until the manifest exists.
    (dest/'core.json').write_bytes(raw)
    return dest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('root',type=Path)
    parser.add_argument('id')
    parser.add_argument('name')
    parser.add_argument('loader',choices=tuple(EXTENSIONS))
    parser.add_argument('extension')
    parser.add_argument('--name-cn')
    parser.add_argument('--cover',type=Path,help='Optional 24-bit BMP system card, ideally 403x312')
    args = parser.parse_args()
    print(create_package(args.root,args.id,args.name,args.loader,args.extension,
                         name_cn=args.name_cn,cover=args.cover))


if __name__ == '__main__':
    main()
