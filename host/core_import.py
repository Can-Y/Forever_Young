"""Read an AX7020 core package into memory. Never unpack or re-sign it."""
from dataclasses import dataclass
import io
import json
from pathlib import Path
import re
import stat
import struct
from zipfile import ZipFile, ZIP_DEFLATED, ZIP_STORED

from PIL import Image, ImageOps

LIMITS = {'core.json':2048, 'core.bin':4045564, 'core.sig':64, 'cover.bmp':54+3*1024**2}
ID = re.compile(r'[A-Z0-9][A-Z0-9_-]{0,23}')
CPS_LOADERS = {'CPS1':('cps1-tv11d',), 'CPS15':('cps15-tv11d',), 'CPS2':('cps2-tv11d','cps2-hi64')}
CPS_LIMITS = {'cps1-tv11d':32<<20, 'cps15-tv11d':32<<20, 'cps2-tv11d':32<<20, 'cps2-hi64':64<<20}
BUILTINS = {'NES','GB','GBA','GBC','SNES','SMS','NEOGEO'}


@dataclass(frozen=True)
class CorePackage:
    id: str
    name: str
    loader: str
    manifest: bytes
    binary: bytes  # image followed by its original 64-byte signature
    cover: bytes


def _read(stream, name, size):
    limit = LIMITS[name]
    if not 0 < size <= limit or (name in ('core.bin','core.sig') and size != limit):
        raise ValueError(f'{name} 大小不符合核心包规范')
    data = stream.read(limit+1)
    if len(data) != size:
        raise ValueError(f'{name} 长度不一致')
    return data


def _archive(path):
    if path.stat().st_size > 16 << 20:
        raise ValueError('核心 ZIP 超过 16 MiB')
    with ZipFile(path) as z:
        if len(z.filelist) > 128:
            raise ValueError('核心 ZIP 条目过多')
        files = {}
        seen = set()
        for item in z.infolist():
            name = item.orig_filename
            key = name.removesuffix('/').casefold()
            if (name != item.filename or '\\' in name or ':' in name or key in seen
                    or any(p in ('', '.', '..') for p in key.split('/'))
                    or stat.S_IFMT(item.external_attr >> 16) not in (0, stat.S_IFREG, stat.S_IFDIR)
                    or item.flag_bits & 1):
                raise ValueError('ZIP 中有不安全路径、重复条目、链接或加密文件')
            seen.add(key)
            if not item.is_dir() and name.rsplit('/',1)[-1].lower() in LIMITS:
                files[name] = item
        manifests = [n for n in files if n.rsplit('/',1)[-1]=='core.json']
        if not manifests and {'cps1.bin','cps15.bin','cps2.bin'} & seen and 'identity.txt' in seen:
            raise ValueError('CPS 板测包缺少核心清单和签名，请选择支持当前主机的安装包')
        if len(manifests) != 1:
            raise ValueError('ZIP 必须包含一个 core.json')
        prefix = manifests[0][:-len('core.json')]
        result = {}
        for full, item in files.items():
            leaf = full.rsplit('/',1)[-1]
            if full != prefix+leaf or leaf not in LIMITS:
                raise ValueError('核心文件必须位于同一目录，文件名使用小写')
            if item.compress_type not in (ZIP_STORED, ZIP_DEFLATED):
                raise ValueError('请使用普通 ZIP 存储或 Deflate 压缩')
            with z.open(item) as stream:
                result[leaf] = _read(stream, leaf, item.file_size)
        return result


def _linked(path):
    return path.is_symlink() or getattr(path, 'is_junction', lambda: False)()


def _directory(path):
    if _linked(path):
        raise ValueError('请直接选择核心目录')
    if not (path/'core.json').is_file():
        root = path/'cores'
        if not root.is_dir() or _linked(root):
            raise ValueError('请选择含 core.json 或 cores/ID/core.json 的目录')
        choices = [d for d in root.iterdir() if not _linked(d) and (d/'core.json').is_file()]
        if len(choices) != 1:
            raise ValueError('请在 cores 中选择单个核心目录')
        path = choices[0]
    result = {}
    for name in LIMITS:
        file = path/name
        if _linked(file):
            raise ValueError(f'核心包不接受链接文件 {name}')
        if file.exists():
            if not file.is_file():
                raise ValueError(f'{name} 不是普通文件')
            with file.open('rb') as stream:
                result[name] = _read(stream, name, file.stat().st_size)
    return result


def _unique(pairs):
    obj = dict(pairs)
    if len(obj) != len(pairs):
        raise ValueError('core.json 存在重复字段')
    return obj


def _bmp(data):
    if not 54 <= len(data) <= LIMITS['cover.bmp'] or data[:2] != b'BM':
        return False
    offset,dib,w,h,planes,bits,compression = struct.unpack_from('<IIiiHHI',data,10)
    return ((offset,dib,planes,bits,compression)==(54,40,1,24,0)
            and 1<=w<=1024 and 1<=h<=1024 and len(data)==54+((w*3+3)&~3)*h)


def core_cover(image):
    """Preserve valid BMPs. Fit other artwork on a 403 x 312 RGB card."""
    if isinstance(image,bytes):
        if _bmp(image):
            return image
        image = io.BytesIO(image)
    with Image.open(image, formats=('PNG','JPEG','BMP','WEBP')) as src:
        if src.width * src.height > 24000000:
            raise ValueError('封面超过 2400 万像素')
        if src.format=='BMP' and src.width<=1024 and src.height<=1024:
            src.fp.seek(0)
            raw = src.fp.read(LIMITS['cover.bmp']+1)
            if _bmp(raw):
                return raw
        art = ImageOps.exif_transpose(src).convert('RGBA')
        art = ImageOps.contain(art,(403,312),Image.Resampling.LANCZOS)
        canvas = Image.new('RGB',(403,312),(8,10,16))
        canvas.paste(art,((403-art.width)//2,(312-art.height)//2),art)
        out = io.BytesIO()
        canvas.save(out,'BMP')
        return out.getvalue()


def read_core_package(path):
    path = Path(path)
    files = _directory(path) if path.is_dir() else _archive(path)
    raw = files['core.json']
    meta = json.loads(raw.decode('utf-8'),object_pairs_hook=_unique)
    keys = {'format','id','name','loader','extension','firmware'}
    if (not isinstance(meta,dict) or not keys<=meta.keys()
            or not all(isinstance(meta[k],str) and meta[k] for k in keys)
            or meta['format']!='AX7020-v1' or not ID.fullmatch(meta['id'])
            or not re.fullmatch(r'\.[a-z0-9]{2,3}',meta['extension'])
            or not meta['name'].isascii() or not meta['name'].isprintable()
            or len(meta['name'])>64 or not re.fullmatch('[a-z0-9_-]{1,32}',meta['loader'])):
        raise ValueError('core.json 格式、名称或核心 ID 无效')
    if meta['id'] in BUILTINS:
        raise ValueError('内置核心 ID 保留，仅可更换主机封面')
    if meta['id'] in CPS_LOADERS or meta['loader'] in CPS_LIMITS:
        if (meta['loader'] not in CPS_LOADERS.get(meta['id'],()) or meta['extension']!='.rom'
                or meta['firmware']!='core.bin'):
            raise ValueError('CPS 核心 ID、加载器、.rom 扩展名或位流类型不匹配')
    if meta['firmware']=='core.bin':
        if not {'core.bin','core.sig'} <= files.keys():
            raise ValueError('独立位流必须同时包含 core.bin 与 core.sig')
        binary = files['core.bin'] + files['core.sig']
    elif meta['firmware']=='builtin' and not {'core.bin','core.sig'} & files.keys():
        binary = b''
    else:
        raise ValueError('firmware 与核心包内容不一致')
    cover = files.get('cover.bmp', b'')
    if cover and not _bmp(cover):
        raise ValueError('cover.bmp 须为 1024×1024 以内的无压缩 24 位 BMP')
    return CorePackage(meta['id'],meta['name'],meta['loader'],raw,binary,cover)
