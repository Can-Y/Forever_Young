"""Client for the AX7020 game import screen."""
from dataclasses import dataclass
import hashlib
import hmac
import io
import ipaddress
from pathlib import Path
import re
import socket
import struct
import unicodedata
from zipfile import ZipFile

from cps_extra import EXTRA as CPS_EXTRA
from core_import import CPS_LIMITS, CPS_LOADERS, CorePackage, ID, core_cover, read_core_package
from PIL import Image, ImageDraw, ImageFont, ImageOps

TYPES = ('自动识别','NES','GB','GBA','SNES','SMS/GG/SG-1000','Neo Geo','GBC')
EXT = {'.nes':1,'.gb':2,'.gba':3,'.sfc':4,'.smc':4,'.sms':5,'.gg':5,'.sg':5,'.bin':5,'.neo':6,'.gbc':7}
DIR = ('','','games/GB/','games/GBA/','games/SNES/','games/SMS/','assets/NEOGEO/','games/GBC/')
MAX = (0, 0x140000+528, 2<<20, 32<<20, (8<<20)+512, (16<<20)+512, 96<<20, 2<<20)
ART = ('.jpg','.jpeg','.png','.bmp','.webp')
# CPS shares backend 5 with SMS, but uses a distinct mailbox and ROM window.
CPS_LIMIT = 32 << 20
# Exact, board-tested integrated images only. An arcade ZIP can contain many
# unrelated .bin members and cannot be assigned by suffix or filename.
CPS_IMAGES = {
    'b7b508d6910478c2cb28d3ddbdb2752cb1a60a42ccad8325dbacf2a50123a71e':'CPS1',
    '7db158eeb4eeb2913494bd8bfb9a006c1714cab2258e20bc7133ba02040ec33b':'CPS1',
    '3d10b8016fe36dfea65e7c41cc3681948e9e754a075f93975cc5dcbd27490234':'CPS15',
    'e003acba00ae13128135c0d310274e35aecc952e8b3a2b2d17030fe0d19f6ff5':'CPS15',
    '192e400cc1ce4a5c959af6c83d0c0ac7c490ce1f11415b3851168fa7f5c2e459':'CPS2',
    '370a986fea71403f4fc3f613fb873bec6057ffa0c079bb716f8b12da77f2f8c6':'CPS2',
}
CPS_IMAGES.update({digest: info[0] for digest,info in CPS_EXTRA.items()})
PORT = 4242
ERRORS = {
    'STALE':'核心列表已变化，请重新连接并添加游戏',
    'PATH':'目录不可访问，请返回上一级后刷新',
    'LIMIT':'目录超过 32768 项或 4 MiB 清单限制',
    'VERSION':'版本号必须高于主机当前版本',
    'FWFORMAT':'固件包与本机不匹配，或当前运行的固件尚未启用网络更新',
    'SIGNATURE':'固件签名或目标板型不正确',
    'AUTH':'配对码错误或已失效，请查看主机屏幕',
    'BAD':'接收端拒绝了文件名、平台或文件大小',
    'EXISTS':'同名游戏或封面已存在，未覆盖',
    'UNSUPPORTED':'当前固件不支持此 ROM 或映射器',
    'NEO':'Neo Geo 仅支持本项目已适配且校验匹配的 AES .neo 包',
    'SPACE':'SD 卡空间不足',
    'IO':'读写 SD 卡失败，请检查卡和文件系统',
    'CHECK':'文件校验失败，请重试',
    'IMAGE':'封面格式不正确',
    'TIMEOUT':'连接超时或已取消',
}

# Exact rows in the v22/v23 multi-system catalog. Keep the original wire
# row (including its extension order) for the authenticated package token.
BUNDLED_ROUTES = {
    'A2600': (5, ('.a26',), 16<<20, 'linear-v1'),
    'A5200': (5, ('.a52',), 16<<20, 'linear-v1'),
    'A7800': (5, ('.a78',), 16<<20, 'linear-v1'),
    'LYNX':  (5, ('.lnx',), 16<<20, 'linear-v1'),
    'SGX':   (5, ('.sgx',), 16<<20, 'linear-v1'),
    'WS':    (5, ('.ws','.wsc'), 16<<20, 'linear-v1'),
    'NGP':   (5, ('.ngp',), 4<<20, 'ngp-tv11'),
    'NGPC':  (5, ('.ngc','.ngpc'), 4<<20, 'ngpc-tv11'),
    'GNG':   (5, ('.rom',), 0x60000, 'gng-k08'),
    'FDS':   (1, ('.fds',), MAX[1], 'legacy'),
    'PSX':   (5, ('.cue',), 4096, 'psx-r5c'),
}
SPECIAL_MEDIA = {
    'PSX':'PSX 需配套安装已登记的光盘镜像、CUE 和 BIOS。普通游戏传输不能单独发送 CUE 或 BIN。',
    'FDS':'当前板端普通上传不支持 FDS 磁盘，请使用配套的整套媒体导入流程。',
    'GNG':'当前 GNG 固件仅支持已登记的诊断镜像，不能直接导入街机分片包。',
}

BUILTIN_IDS=('', 'NES','GB','GBA','SNES','SMS','NEOGEO','GBC')

@dataclass(frozen=True)
class Destination:
    id: str
    backend: int
    title: str
    extensions: tuple[str,...]
    limit: int
    abi: str
    token: bytes

    @property
    def package(self):
        return self.id not in BUILTIN_IDS

    @property
    def directory(self):
        return f'games/{self.id}/' if self.package else DIR[self.backend]

    @property
    def label(self):
        return f'{self.id} · {self.title}' if self.package else self.title


def parse_cores(data):
    error='主机核心列表无效'
    if len(data)>8192 or not data.startswith(b'ZGC1\n') or not data.endswith(b'\n'):
        raise ValueError(error)
    rows=data[5:-1].split(b'\n')
    if not 1<=len(rows)<=31:raise ValueError(error)
    entries=[]
    for row in rows:
        fields=row.decode('ascii').split('\t')
        if len(fields)!=6:raise ValueError(error)
        ident,number,title,suffixes,bound,abi=fields
        core=int(number)
        limit=int(bound)
        exts=tuple(suffixes.split(','))
        if ident in BUNDLED_ROUTES:
            if ((core,exts,limit,abi)!=BUNDLED_ROUTES[ident] or not title
                    or not title.isprintable() or len(title)>64 or any(e.id==ident for e in entries)):
                raise ValueError(error)
            entries.append(Destination(ident,core,title,exts,limit,abi,hashlib.sha256(row).digest()))
            continue
        cps=ident in CPS_LOADERS
        expected_limit=CPS_LIMITS.get(abi) if cps else None
        if (not re.fullmatch(r'[A-Z0-9][A-Z0-9_-]{0,23}',ident)
                or not 1<=core<len(MAX) or not 0<limit<=((expected_limit or CPS_LIMIT) if cps else MAX[core]) or not title
                or not title.isprintable() or len(title)>64 or any(e.id==ident for e in entries)
                or any(not re.fullmatch(r'\.[a-z0-9]{2,3}',ext) for ext in exts)
                or (ident in BUILTIN_IDS and ident!=BUILTIN_IDS[core])
                or (ident not in BUILTIN_IDS and abi!='md-rom1' and len(exts)!=1)):
            raise ValueError(error)
        if cps:
            if (core,exts)!=(5,('.rom',)) or abi not in CPS_LOADERS[ident] or limit!=expected_limit:
                raise ValueError(error)
        elif abi=='md-rom1':
            if (ident,core,exts,limit)!=('MD',5,('.md','.gen','.bin'),0x400200):
                raise ValueError(error)
        elif abi=='linear-v1':
            if core!=5 or ident in BUILTIN_IDS or limit>16<<20:raise ValueError(error)
        elif abi!='legacy' or any(EXT.get(ext)!=core for ext in exts):
            raise ValueError(error)
        entries.append(Destination(ident,core,title,exts,limit,abi,hashlib.sha256(row).digest()))
    return tuple(entries)


def list_cores(host,code,port=PORT):
    try:return _exchange(host,code,10,'ZGC1-MULTI',(),None,port)
    except ListingUnavailable:return None


CORE_ERRORS = {
    'BAD':'旧固件不支持核心管理或请求无效，请核对核心包和主机固件',
    'PACKAGE':'核心包格式或加载器与主机不兼容，请检查主机固件是否支持该核心',
    'RESERVED':'内置核心 ID 保留，不能安装或更新',
    'NOTFOUND':'主机未找到此核心，请刷新列表后选择正确的操作',
    'CONFLICT':'核心 ID 或文件冲突，请刷新列表并核对核心包',
    'BUSY':'主机正在处理其他任务，请稍后重试',
    'STALE':'核心列表已变化，请重新连接并核对目标核心',
    'SIGNATURE':'核心包签名验证失败或与主机基础位流不匹配',
    'EXISTS':'核心已存在，未覆盖。如需替换请选择更新核心',
    'LIMIT':'已达到主机核心数量或容量限制',
}


class CatalogRefreshError(RuntimeError):
    """The receiver confirmed the change, but its new catalog is unavailable."""


def _send_core(host,code,op,ident,parts,progress,port):
    if not ID.fullmatch(ident):
        raise ValueError('核心 ID 应为 1 到 24 位大写字母、数字、下划线或连字符')
    _exchange(host,code,op,ident,parts,progress or (lambda _:None),port)
    try:
        catalog=list_cores(host,code,port)
        if not catalog or not any(e.id==ident for e in catalog):
            raise ValueError('最新核心列表中缺少 '+ident)
        return catalog
    except Exception as exc:
        raise CatalogRefreshError(f'主机已确认写入 {ident}，列表刷新失败，请重新连接核对。{exc}') from exc


def send_core_package(host,code,package,update=False,progress=None,port=PORT):
    """Install (12) or explicitly update (13). Return the refreshed catalog."""
    if not isinstance(update,bool):
        raise TypeError('update must be True or False')
    if not isinstance(package,CorePackage):
        package=read_core_package(package)
    if package.id in BUILTIN_IDS:
        raise ValueError(CORE_ERRORS['RESERVED'])
    parts=(package.manifest,package.binary,package.cover)
    return _send_core(host,code,13 if update else 12,package.id,parts,progress,port)


def send_core_cover(host,code,core_id,image,progress=None,port=PORT):
    """Replace one system card (14), preserving core files and game artwork."""
    return _send_core(host,code,14,core_id,(core_cover(image),b'',b''),progress,port)


def check_destination(game,catalog):
    # A game queued before connecting still has the legacy SMS wire ID.
    # Bind it to the separate library only when the board advertises it.
    if game.destination is None and game.core==5 and catalog:
        ext=Path(game.name).suffix
        ident={'.gg':'GG','.sg':'SG-1000'}.get(ext)
        game.destination=next((e for e in catalog if e.id==ident and e.backend==5
                               and e.abi=='legacy' and e.extensions==(ext,)),None)
        if not game.destination:
            game.destination=next((e for e in catalog if e.id=='SMS' and e.backend==5
                                   and e.abi=='legacy' and ext in e.extensions),None)
    if game.destination and game.destination.package:
        if not catalog or game.destination not in catalog:raise ValueError(ERRORS['STALE'])
    elif catalog is not None and not any(not e.package and e.backend==game.core
            and Path(game.name).suffix in e.extensions for e in catalog):
        raise ValueError(ERRORS['STALE'])


@dataclass
class Game:
    path: Path
    core: int
    member: str
    name: str
    cover: Path | None = None
    state: str = ''
    destination: Destination | None = None

    @property
    def directory(self):
        d=self.destination
        if d and d.id=='SMS' and d.title=='SMS/GG/SG-1000':
            folder={'.gg':'GG','.sg':'SG-1000'}.get(Path(self.name).suffix)
            if folder:return f'games/{folder}/'
        return d.directory if d else DIR[self.core]

    @property
    def title(self):
        return self.destination.title if self.destination else TYPES[self.core]

    @property
    def target(self):
        return '/mnt/sd/' + self.directory + self.name

def basename(text):
    s=unicodedata.normalize('NFKD',text).encode('ascii','ignore').decode()
    s=re.sub(r'[^a-zA-Z0-9 ._()+-]+',' ',s).strip(' .')
    s=re.sub(r' +',' ',s)
    if not s or len(s)>28 or s!=text:
        tag=hashlib.sha256(text.encode()).hexdigest()[:6]
        s=(s[:21].rstrip(' .') or 'Game')+'_'+tag
    return s

def validate_name(stem):
    if (not re.fullmatch(r'[A-Za-z0-9 ._()+-]{1,28}',stem) or stem!=stem.strip(' .')
            or stem.split('.')[0].upper() in {'CON','PRN','AUX','NUL',*[f'{s}{i}' for s in ('COM','LPT') for i in range(1,10)]}):
        raise ValueError('请使用 1 到 28 位英文、数字、空格或 . _ ( ) + - 命名')

def _image_bytes(path,member,limit):
    if member:
        with ZipFile(path) as z, z.open(member) as f:
            return f.read(limit+1)
    with path.open('rb') as f:
        return f.read(limit+1)


def _check_cps(ident,target):
    if ident is None:
        raise ValueError('无法核验此 CPS 镜像，请使用与当前主机匹配的整合 .rom 文件')
    if ident!=target.id:
        raise ValueError(f'镜像属于 {ident}，与所选 {target.id} 不符')


def inspect(path,chosen=0,catalog=None):
    destination=chosen if isinstance(chosen,Destination) else None
    extensions={ext for e in catalog for ext in e.extensions} if catalog is not None else set(EXT)
    if destination:extensions.update(destination.extensions)
    path=Path(path)
    if destination and destination.id in SPECIAL_MEDIA:
        raise ValueError(SPECIAL_MEDIA[destination.id])
    if path.suffix.lower() in ('.cue','.chd','.iso','.7z') and any(e.id=='PSX' for e in catalog or ()):
        raise ValueError(SPECIAL_MEDIA['PSX'])
    member=''
    name=path.name
    size=path.stat().st_size
    if path.suffix.lower()=='.zip':
        with ZipFile(path) as z:
            items=[i for i in z.infolist() if not i.is_dir() and
                   not i.filename.startswith('__MACOSX/') and Path(i.filename).suffix.lower() in extensions]
            if any(Path(i.filename).suffix.lower()=='.cue' for i in items):
                raise ValueError(SPECIAL_MEDIA['PSX'])
            if len(items)!=1:
                raise ValueError('ZIP 内须有且仅有一个支持的游戏文件。CPS 需使用整合 .rom，Neo Geo 需使用已适配的 .neo')
            member=items[0].filename
            name=Path(member).name
            size=items[0].file_size
    ext=Path(name).suffix.lower()
    if ext=='.rom' and not destination and not catalog:
        raise ValueError('请先连接主机，获取支持 .rom 的核心列表')
    candidates=[e for e in catalog or () if ext in e.extensions]
    profile=None
    if ext=='.rom' and (any(e.id in CPS_LOADERS for e in candidates)
                         or (destination and destination.id in CPS_LOADERS)):
        max_read=(destination.limit if destination and destination.id in CPS_LOADERS
                  else max((e.limit for e in candidates if e.id in CPS_LOADERS),default=CPS_LIMIT))
        if not 0<size<=max_read:raise ValueError(f'镜像为空或超过 {max_read>>20} MiB')
        digest=hashlib.sha256(_image_bytes(path,member,max_read)).hexdigest()
        actual=CPS_IMAGES.get(digest)
        profile=CPS_EXTRA.get(digest)
        if destination is None and actual:
            destination=next((e for e in candidates if e.id==actual),None)
            if not destination:raise ValueError(f'请先安装 {actual} 核心')
        if destination and destination.id in CPS_LOADERS:
            _check_cps(actual,destination)
        elif destination is None and all(e.id in CPS_LOADERS for e in candidates):
            raise ValueError('无法核验此 CPS 镜像，请选择已适配的整合 .rom 文件')
    if catalog is not None:
        if destination is None:
            native=[e for e in candidates if not e.package]
            if len(native)==1:destination=native[0]
            elif len(candidates)==1:destination=candidates[0]
            elif candidates:raise ValueError('多个核心支持此文件，请先选择目标核心')
        if destination not in candidates:raise ValueError('主机或所选核心不支持此文件格式')
    if destination and destination.id in SPECIAL_MEDIA:
        raise ValueError(SPECIAL_MEDIA[destination.id])
    if destination and ext not in destination.extensions:raise ValueError('扩展名与目标核心不匹配')
    core=destination.backend if destination else EXT.get(ext)
    if not core:
        raise ValueError('不支持该扩展名，请选择 .nes / .gb / .gbc / .gba / .sfc / .smc / .sms / .gg / .sg / .bin / .neo')
    if chosen and not isinstance(chosen,Destination) and chosen!=core:
        raise ValueError(f'文件类型与指定平台 {TYPES[chosen]} 不一致')
    if ext=='.bin' and not chosen:
        raise ValueError('BIN 文件类型不明确，请先选择对应主机（如 SMS 或 MD）')
    if not 0<size<=(destination.limit if destination else MAX[core]):
        raise ValueError('文件为空或超过平台容量')
    if destination and destination.id=='NGPC' and ext=='.ngpc':
        ext='.ngc'  # Leave room for a 28-byte stem in the 32-byte wire name.
    base=basename(Path(name).stem)
    if profile and destination and profile[0]==destination.id and base.lower()==profile[1]:
        base=profile[2]
    validate_name(base)
    item=Game(path,core,member,base+ext,destination=destination)
    keys={path.stem.lower(),Path(name).stem.lower(),base.lower()}
    if core==6:
        keys.add(Path(name).stem.lower().removesuffix('-aes'))
    item.cover=next((f for f in path.parent.iterdir() if f.suffix.lower() in ART and
                     f.stem.lower() in keys and f.is_file()),None)
    return item

def title_cover(game):
    """Make both menu images from the final SD name, without a local sidecar."""
    image=Image.new('RGB',(600,480),'#151e31')
    draw=ImageDraw.Draw(image)
    draw.rectangle((0,0,599,15),fill='#62f2c5')
    draw.text((40,55),game.title,fill='#62f2c5',font=ImageFont.load_default(size=38))
    title=Path(game.name).stem
    font=ImageFont.load_default(size=48)
    if draw.textlength(title,font=font)>520:
        cut=max(i for i in range(1,len(title)) if draw.textlength(title[:i],font=font)<=520)
        split=title.rfind(' ',0,cut+1)
        if split>0:cut=split
        draw.text((40,170),title[:cut],font=font,fill='white')
        title=title[cut:].lstrip()
        # Fit the remaining title in the second line.
        size=48
        while draw.textlength(title,font=font)>520:
            size-=1
            font=ImageFont.load_default(size=size)
    draw.text((40,235),title,font=font,fill='white')
    draw.text((40,400),'FPGAer Zone',font=ImageFont.load_default(size=26),fill='#97abc9')
    buf=io.BytesIO()
    image.save(buf,'PNG')
    buf.seek(0)
    return buf

def covers(path):
    if not path:
        raise ValueError('请提供游戏封面')
    with Image.open(path) as source:
        if source.width*source.height>24000000:
            raise ValueError('封面超过 2400 万像素，请提供较小的图片')
        im=ImageOps.exif_transpose(source).convert('RGBA')
        rgb=Image.new('RGB',im.size,(8,10,16))
        rgb.paste(im,mask=im.getchannel('A'))
        rgb.thumbnail((1024,1024),Image.Resampling.LANCZOS)
        small=ImageOps.contain(rgb,(200,160),Image.Resampling.LANCZOS)
        thumb=Image.new('RGB',(200,160))
        thumb.paste(small,((200-small.width)//2,(160-small.height)//2))
        def bmp(pic):
            buf=io.BytesIO()
            pic.save(buf,'BMP')
            return buf.getvalue()
        return bmp(thumb),bmp(rgb)

def payload(game):
    validate_name(Path(game.name).stem)
    d=game.destination
    limit=d.limit if d else MAX[game.core]
    if (d and (d.backend!=game.core or Path(game.name).suffix not in d.extensions)) or (
            not d and EXT.get(Path(game.name).suffix)!=game.core):
        raise ValueError('扩展名和目标平台不匹配')
    if d and d.id in SPECIAL_MEDIA:
        raise ValueError(SPECIAL_MEDIA[d.id])
    if d and d.id in BUNDLED_ROUTES:
        from bundled_media import cartridge
        if d.id.startswith('A'):
            data=cartridge(d.id,game.path,None)
        else:
            data=cartridge(d.id,game.path,_image_bytes(game.path,game.member,limit))
    else:
        data=_image_bytes(game.path,game.member,limit)
    if d and d.id in CPS_LOADERS:
        _check_cps(CPS_IMAGES.get(hashlib.sha256(data).hexdigest()),d)
    if not 0<len(data)<=limit:
        raise ValueError('游戏大小不符合平台限制')
    if game.core==1 and not data.startswith(b'NES\x1a'):
        raise ValueError('缺少 iNES 文件头')
    if game.core==6 and not game.name.endswith('-aes.neo'):
        raise ValueError(ERRORS['NEO'])
    return (data,*covers(game.cover or title_cover(game)))

@dataclass
class Firmware:
    version: int
    manifest: bytes
    image: bytes
    name: str = 'AX7020-FIT'
    core: int = 7

def read_firmware(path):
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
    from cryptography.exceptions import InvalidSignature
    from release_key import PUBLIC_KEY
    path=Path(path)
    if not (8<<20)+128<=path.stat().st_size<=(128<<20)+128:
        raise ValueError('文件大小不符合 AX7020 完整固件包格式')
    with path.open('rb') as f:
        manifest=f.read(128)
        if len(manifest)!=128:raise ValueError('固件包头不完整')
        magic,board,v,size,sha=struct.unpack('!8s16sII32s',manifest[:64])
        if magic!=b'FZFW0001' or board.rstrip(b'\0')!=b'AX7020-6CORE':
            raise ValueError('请选择 AX7020 TV11 .zfw 固件包')
        try:Ed25519PublicKey.from_public_bytes(PUBLIC_KEY).verify(manifest[64:],manifest[:64])
        except InvalidSignature:raise ValueError(ERRORS['SIGNATURE']) from None
        image=f.read((128<<20)+1)
        if len(image)!=size or hashlib.sha256(image).digest()!=sha or image[:4]!=b'\xd0\x0d\xfe\xed':
            raise ValueError('固件内容与签名清单不一致')
        return Firmware(v,manifest,image)

def exact(sock,n):
    buf=bytearray()
    while len(buf)<n:
        part=sock.recv(n-len(buf))
        if not part:raise ConnectionError('接收端已关闭，请确认主机仍在接收页面')
        buf+=part
    return bytes(buf)

@dataclass(frozen=True)
class CardEntry:
    name: str
    directory: bool
    size: int

class ListingUnavailable(ValueError):
    """A pre-browser ZGX1 receiver rejected request 8."""

def parse_listing(data):
    records=[]
    offset=0
    while offset<len(data):
        if len(data)-offset<10 or len(records)>=32768:
            raise ValueError('目录记录损坏')
        kind,size,length=struct.unpack_from('!BQB',data,offset)
        offset+=10
        if kind>1 or not length or offset+length>len(data):
            raise ValueError('目录记录损坏')
        name=data[offset:offset+length].decode('utf-8')
        if name.startswith('.') or any(c in name for c in ('/',chr(92),chr(0))):
            raise ValueError('目录名称无效')
        records.append(CardEntry(name,bool(kind),size))
        offset+=length
    return sorted(records,key=lambda entry:(not entry.directory,entry.name.casefold()))

def list_sd(host,code,path='',port=PORT):
    raw=path.encode('utf-8')
    if len(raw)>1023 or (path and any(not p or p.startswith('.') or chr(92) in p
                                     or chr(0) in p for p in path.split('/'))):
        raise ValueError('SD 卡相对路径无效或过长')
    return _exchange(host,code,8,'',(raw,b'',b''),None,port)

def send_game(host,code,game,progress=lambda percent:None,port=PORT):
    if isinstance(game,Firmware):
        parts=(game.manifest,game.image,b'')
    else:
        parts=payload(game) if game else ()
    # ZGX1 wire IDs 7 and 8 are firmware and list_sd. GBC uses 9.
    if isinstance(game,Game) and game.destination and game.destination.package:
        return _exchange(host,code,11,game.name,parts,progress,port,game.destination.token)
    wire_id = 9 if isinstance(game,Game) and game.core==7 else game.core if game else 0
    return _exchange(host,code,wire_id,game.name if game else '',parts,progress,port)

def _exchange(host,code,core,name,parts,progress,port,token=None):
    ip=str(ipaddress.IPv4Address(host.strip()))
    if not re.fullmatch('[0-9]{10}',code):
        raise ValueError('请输入电视上显示的 10 位配对码')
    key=code.encode()
    header=struct.pack('!4sB3x32sIII',b'ZGX1',core,name.encode('ascii'),
                       *([len(p) for p in parts] or [0,0,0]))
    header+=(b''.join(hashlib.sha256(p).digest() for p in parts) if parts else bytes(96))
    if core==11:
        if not token or len(token)!=32:raise ValueError(ERRORS['STALE'])
        route=token+header[52:84]
        header=header[:52]+hashlib.sha256(route).digest()+header[84:]
    assert len(header)==148
    with socket.create_connection((ip,port),timeout=6) as sock:
        sock.settimeout(100)
        challenge=exact(sock,32)
        if challenge[:4]!=b'ZGX1':raise ValueError('接收端版本不匹配')
        tag=hmac.digest(key,challenge+header,'sha256')
        sock.sendall(header+tag)
        def reply(expected):
            raw=exact(sock,16)
            msg=raw.rstrip(b'\0').decode('ascii',errors='replace')
            if msg=='AUTH':raise ValueError(ERRORS['AUTH'])
            proof=exact(sock,32)
            if not hmac.compare_digest(proof,hmac.digest(key,tag+raw,'sha256')):
                raise ValueError('接收端身份验证失败')
            if core in (8,10) and msg=='BAD':
                raise ListingUnavailable('此固件仅支持传输，请更新主机固件以浏览目录')
            if core in (12,13,14) and msg in CORE_ERRORS:
                raise ValueError(CORE_ERRORS[msg])
            if msg!=expected:
                raise ValueError(ERRORS.get(msg,'主机返回 '+msg))
        if core in (8,10):
            if core==8:
                reply('READY')
                sock.sendall(parts[0])
            reply('LIST' if core==8 else 'CORES')
            length=exact(sock,4)
            size=int.from_bytes(length,'big')
            if size>(8192 if core==10 else 4<<20):raise ValueError(ERRORS['LIMIT'])
            data=exact(sock,size)
            proof=hmac.digest(key,tag+hashlib.sha256(length+data).digest(),'sha256')
            if not hmac.compare_digest(proof,exact(sock,32)):
                raise ValueError('SD 卡目录校验失败')
            reply('OK')
            return parse_cores(data) if core==10 else parse_listing(data)
        if core==11:
            reply('TARGET')
            sock.sendall(route)
        if parts:
            reply('READY')
            sent=0
            total=sum(map(len,parts))
            for index,part in enumerate(parts):
                if core==7 and index==1:reply("SIGNED")
                for off in range(0,len(part),65536):
                    chunk=memoryview(part)[off:off+65536]
                    sock.sendall(chunk)
                    sent+=len(chunk)
                    progress(99*sent//total)
        reply('OK')
        progress(100)
