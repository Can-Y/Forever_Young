"""TV11 MD v8 network audio receiver. Play live PCM only, with no recording."""
import argparse
from collections import deque
import ctypes as c
import socket
import struct
import time

class Format(c.Structure):
    _pack_=2
    _fields_=[('tag',c.c_uint16),('channels',c.c_uint16),('rate',c.c_uint32),
              ('bytes_sec',c.c_uint32),('align',c.c_uint16),('bits',c.c_uint16),('cb',c.c_uint16)]


class Header(c.Structure):
    _fields_=[('data',c.c_void_p),('length',c.c_uint32),('recorded',c.c_uint32),
              ('user',c.c_size_t),('flags',c.c_uint32),('loops',c.c_uint32),
              ('next',c.c_void_p),('reserved',c.c_size_t)]


class Player:
    def __init__(self):
        self.api=c.WinDLL('winmm')
        self.handle=c.c_void_p()
        fmt=Format(1,2,16000,64000,4,16,0)
        self.check(self.api.waveOutOpen(c.byref(self.handle),-1,c.byref(fmt),0,0,0))
        self.pending=deque()
        self.completed=0

    @staticmethod
    def check(code):
        if code:raise OSError(f'Windows waveOut error {code}')

    def retire(self):
        while self.pending and self.pending[0][0].flags&1:
            header,buf=self.pending.popleft()
            self.check(self.api.waveOutUnprepareHeader(self.handle,c.byref(header),c.sizeof(header)))
            self.completed+=1

    def play(self,pcm):
        data=c.create_string_buffer(pcm,len(pcm))
        header=Header(c.addressof(data),len(pcm))
        self.check(self.api.waveOutPrepareHeader(self.handle,c.byref(header),c.sizeof(header)))
        self.pending.append((header,data))
        self.check(self.api.waveOutWrite(self.handle,c.byref(header),c.sizeof(header)))

    def close(self):
        self.api.waveOutReset(self.handle)
        self.retire()
        self.api.waveOutClose(self.handle)


def receive(seconds,mute):
    player=None if mute else Player()
    sock=socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET,socket.SO_RCVBUF,262144)
    sock.bind(('192.168.1.3',0))
    sock.settimeout(.008)
    peer=('192.168.1.222',4258)
    print('MD v8 · 192.168.1.222 · 16 kHz stereo · Ctrl+C to stop',flush=True)
    start=time.monotonic()
    next_poll=last=status=expected=0
    packets=nonzero=lost=late=peak=played=0
    queue=deque()
    primed=False
    try:
        while not seconds or time.monotonic()-start<seconds:
            now=time.monotonic()
            if now>=next_poll:
                sock.sendto(b'MD8PLAY1',peer)
                next_poll=now+1
            try:packet,src=sock.recvfrom(2048)
            except (socket.timeout,ConnectionResetError):packet=b''
            if len(packet)==652 and src==peer and packet[:4]==b'MD8A':
                seq,rate=struct.unpack_from('!II',packet,4)
                if rate!=16000:continue
                if now-last>0.6 or seq==0:
                    queue.clear();primed=False;expected=seq
                if seq<expected:
                    late+=1
                    continue
                lost+=seq-expected
                expected=seq+1;last=now;packets+=1
                pcm=packet[12:]
                if any(pcm):nonzero+=1
                peak=max(peak,max(map(abs,struct.unpack('<320h',pcm))))
                if player:queue.append(pcm)
            if player:
                player.retire()
                if len(queue)>32:
                    while len(queue)>12:queue.popleft();late+=1
                if not player.pending and not queue:primed=False
                if len(queue)>=9 or (queue and now-last>.16):primed=True
                while primed and queue and len(player.pending)<10:player.play(queue.popleft())
                played=player.completed
            if now>=status:
                status=now+3
                print(f'RX={packets} active={nonzero} peak={peak} played={played} lost={lost} late={late}',flush=True)
    except KeyboardInterrupt:
        pass
    finally:
        sock.close()
        if player:player.close()
        print(f'END RX={packets} active={nonzero} peak={peak} played={played} lost={lost} late={late}',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--seconds',type=int,default=0)
    parser.add_argument('--mute',action='store_true',help='verify the stream without opening the sound device')
    args=parser.parse_args()
    receive(args.seconds,args.mute)
