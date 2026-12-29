"""PC-side media checks matching the TV22 SD staging formats."""
from pathlib import Path
import sys


def cartridge(ident,path,data):
    if ident in ('A2600','A5200','A7800'):
        # Share the package builder's A78 header checks and A52 bank expansion.
        from atari_cart import read_image
        ext,rom=read_image(path)
        if ident!='A'+ext[2:]+'00':
            raise ValueError('Atari 卡带类型与目标主机不匹配')
        return rom

    size=len(data)
    if ident=='WS':
        if (not 65536<=size<=16777216 or size&(size-1) or data[-5]>5 or data[-3]&1
                or sum(data[:-2])%65536!=int.from_bytes(data[-2:],'little')):
            raise ValueError('WS/WSC 卡带布局或校验和不符合当前核心要求')
    elif ident in ('NGP','NGPC'):
        pc=int.from_bytes(data[28:31],'little')
        if (size not in (524288,1048576,2097152,4194304)
                or not (0x200000<=pc<0x400000 or (size==4194304 and 0x800000<=pc<0xa00000))
                or (ident=='NGP' and data[35]==16)):
            raise ValueError('NGP/NGPC 卡带类型或入口地址不匹配')
    elif ident=='LYNX':
        if size not in (65536,131072,262144,524288) or data.startswith(b'LYNX'):
            raise ValueError('Lynx 仅接收支持的无头卡带镜像')
    elif ident=='SGX':
        if size not in (524288,1048576) or data[0x1fff]<0xe0 or data[0x1ffe:0x2000]==b'\xff\xff':
            raise ValueError('SGX 卡带大小或复位向量无效')
    return data
