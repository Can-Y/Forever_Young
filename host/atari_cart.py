"""Inspect or stage local, uncompressed NTSC cartridges for the ATARI package."""
from pathlib import Path
from zipfile import ZipFile, BadZipFile
import argparse
from collections import Counter

TYPES={'.a26':(2048,4096,8192,16384,32768),'.a52':(4096,8192,16384,32768),
       '.a78':(16384,32768,49152,131072)}


def read_image(p, mapping='auto'):
    ext=p.suffix.lower()
    if ext=='.zip':
        with ZipFile(p) as z:
            entries=[e for e in z.infolist() if not e.is_dir() and Path(e.filename).suffix.lower() in TYPES]
            if len(entries)!=1 or entries[0].file_size>131200:
                raise ValueError('expected one bounded .a26/.a52/.a78')
            ext=Path(entries[0].filename).suffix.lower()
            b=z.read(entries[0])
    elif ext in TYPES and p.stat().st_size<=131200:
        b=p.read_bytes()
    else:
        raise ValueError('unsupported extension or size')
    if any(tag in p.stem.lower() for tag in ('(europe','(pal','(brazil')):
        raise ValueError('non-NTSC tag')
    if ext=='.a78' and len(b)%16384==128:
        h,b=b[:128],b[128:]
        if h[1:10]!=b'ATARI7800' or h[0] not in (1,2,3,4) or int.from_bytes(h[49:53],'big')!=len(b) or h[57]&1:
            raise ValueError('bad or PAL A78 header')
        banked=len(b)==131072
        if h[0]==4:
            if any(h[66:70]) or h[64]!=int(banked) or h[65] not in ((0,5) if banked else (0,)):
                raise ValueError('unsupported A78 v4 hardware')
        elif h[53] or h[54] not in ((2,18) if banked else (0,)):
            raise ValueError('unsupported A78 hardware')
    if len(b) not in TYPES[ext]:
        raise ValueError('unsupported size')
    pc=int.from_bytes(b[-2:] if ext=='.a52' else b[-4:-2],'little')
    if pc==65535 or (ext=='.a52' and not 0x4000<=pc<0xc000) or (ext=='.a26' and not pc&0x1000) or (
        ext=='.a78' and pc<max(0x4000,65536-len(b))):
        raise ValueError('invalid entry vector')
    if ext=='.a52':
        if len(b)==16384 and (mapping=='aabb' or (mapping=='auto' and pc<0x8000)):
            b=b[:8192]*2+b[8192:]*2
        else:
            b=b*(32768//len(b))
    return ext,b


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('--out',type=Path)
    parser.add_argument('--mapping',choices=['auto','abab','aabb'],default='auto')
    args=parser.parse_args()
    paths=[args.source]
    if args.source.is_dir():
        if args.mapping!='auto':
            parser.error('choose one cartridge for a mapping override')
        paths=sorted(p for p in args.source.iterdir() if p.is_file() and p.suffix.lower() in (*TYPES,'.zip'))
    counts=Counter()
    for p in paths:
        try:
            ext,data=read_image(p,args.mapping)
            if args.out:
                folder=args.out/'games'/('A'+ext[2:]+'00')
                folder.mkdir(parents=True,exist_ok=True)
                with (folder/(p.stem+ext)).open('xb') as f:
                    f.write(data)
            counts[ext]+=1
        except (ValueError,OSError,BadZipFile,RuntimeError) as e:
            counts['skipped']+=1
            print('SKIP',p.name,e)
    print('staged' if args.out else 'candidates',dict(counts))
    if counts['skipped']==len(paths):
        raise SystemExit(1)


if __name__=='__main__':
    main()
