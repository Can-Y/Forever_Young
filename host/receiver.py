"""TV11 v9 live audio. No microphone, file recording or kernel driver."""
import argparse
import collections
import ctypes as c
import json
import socket
import struct
import time
import sys
from pathlib import Path
import numpy as np

NAMES=('menu', 'NES', 'GB', 'GBA', 'SNES', 'SMS', 'Neo Geo', 'GBC', 'MD', 'CPS1', 'CPS1.5', 'CPS2', 'PCE', 'PSX', 'Atari 2600', 'Atari', 'SuperGrafx', 'WS / WSC', 'NGP', 'NGPC', 'FDS', 'Lynx', 'GNG')
HEADER=struct.Struct('!4sBBH7I')
BLOCK=240
FS=48000
PERIOD=BLOCK/FS
PEER=('192.168.1.222',4258)
PC='192.168.1.3'

def timer():
    return time.monotonic_ns()//1000

class WaveFormat(c.Structure):
    _pack_=2
    _fields_=[('tag',c.c_uint16),('channels',c.c_uint16),('rate',c.c_uint32),
              ('bytes_sec',c.c_uint32),('align',c.c_uint16),('bits',c.c_uint16),('cb',c.c_uint16)]

class WaveHeader(c.Structure):
    _fields_=[('data',c.c_void_p),('length',c.c_uint32),('recorded',c.c_uint32),
              ('user',c.c_size_t),('flags',c.c_uint32),('loops',c.c_uint32),
              ('next',c.c_void_p),('reserved',c.c_size_t)]

class Output:
    def __init__(self):
        self.lib=c.WinDLL('winmm')
        self.handle=c.c_void_p()
        self.queue=collections.deque()
        self.done=0
        self.last_done=None
        self.max_gap=0.
        fmt=WaveFormat(1,2,FS,FS*4,4,16,0)
        self.check(self.lib.waveOutOpen(c.byref(self.handle),-1,c.byref(fmt),0,0,0))
        self.lib.timeBeginPeriod(1)
    @staticmethod
    def check(code):
        if code:raise OSError(f'Windows waveOut error {code}')
    def poll(self):
        while self.queue and self.queue[0][0].flags&1:
            header,buf,receipt=self.queue.popleft()
            now=timer()
            if self.last_done is not None:
                self.max_gap=max(self.max_gap,(now-self.last_done)/1000)
            self.last_done=now
            if receipt:
                summary_stats,rx,prior=receipt
                elapsed=(timer()-rx)/1000
                summary_stats['done'].append(elapsed)
                if prior is not None:summary_stats['path'].append(elapsed+prior)
            self.check(self.lib.waveOutUnprepareHeader(self.handle,c.byref(header),c.sizeof(header)))
            self.done+=1
    def play(self,raw,receipt=None):
        buf=c.create_string_buffer(raw,len(raw))
        header=WaveHeader(c.addressof(buf),len(raw))
        self.check(self.lib.waveOutPrepareHeader(self.handle,c.byref(header),c.sizeof(header)))
        self.queue.append((header,buf,receipt))
        self.check(self.lib.waveOutWrite(self.handle,c.byref(header),c.sizeof(header)))
    def close(self):
        deadline=time.monotonic()+.3
        while self.queue and time.monotonic()<deadline:
            self.poll();time.sleep(.002)
        self.lib.waveOutReset(self.handle)
        self.poll()
        self.lib.waveOutClose(self.handle)
        self.lib.timeEndPeriod(1)

def parse(data):
    if len(data)<HEADER.size:return
    magic,core,kind,count,rate,epoch,seq,pending,drops,token,tx=HEADER.unpack_from(data)
    if magic!=b'FZA9' or not 1<=core<len(NAMES) or not NAMES[core] or kind>2:return
    if rate!={6:55556,8:16000}.get(core,48000):return
    if count!=(0 if kind else {6:256,8:80}.get(core,240)):return
    if len(data)!=HEADER.size+count*4 or pending>2048:return
    return (core,kind,count,rate,epoch,seq,pending,drops,token,tx,data[HEADER.size:])

def summary(values):
    if not len(values):return None
    return [round(float(v),3) for v in np.percentile(values,[50,95,100])]

class Stream:
    """Native PCM packets -> 5 ms blocks at 48 kHz, with bounded buffering."""
    def __init__(self,core,rate,epoch,out,latency,volume,now):
        self.core,self.nominal,self.epoch=core,rate,epoch
        self.out=out;self.volume=volume
        out.last_done=None;out.max_gap=0.
        self.empty_events=0;self.was_queued=False
        self.watermarks=[]
        self.rate=52800. if core==6 else float(rate)
        self.latency=latency
        self.start=self.last=now
        self.data=np.empty((16384,2),np.float64)
        self.used=0;self.offset=0.
        self.seq=None
        self.ready=False
        self.fade=True
        self.dc=None
        self.prev=np.zeros(2)
        self.tail=np.zeros(2)
        self.total=self.active=self.received=self.lost=self.late=self.fifo=0
        self.under=self.over=self.peak=self.clips=self.maxstep=self.spikes=0
        self.squares=0.
        self.frames=self.rendered=0
        self.stats={k:collections.deque(maxlen=12000) for k in ('rtt','fifo','queue','est','gap','done','path')}
        self.timing=collections.deque()
        self.receipts=collections.deque()
        self.ramp=np.linspace(0,1,BLOCK)[:,None]
        self.index=np.arange(BLOCK)
        self.last_drop=0
    def push(self,packet,now):
        core,kind,n,rate,epoch,seq,depth,drops,token,tx,raw=packet
        if kind==1:
            rtt=((now-token)&0xffffffff)/1000
            if rtt<800:self.stats['rtt'].append(rtt)
            return
        if kind!=0:return
        if self.seq is not None and seq<self.seq:
            self.late+=1;return
        if self.received:self.stats['gap'].append((now-self.last)/1000)
        if self.seq is not None and seq!=self.seq:
            self.lost+=seq-self.seq
            self.restart()
        if drops>self.last_drop and self.received:self.restart()
        self.last_drop=drops
        self.fifo=drops
        self.seq=seq+1;self.received+=1
        self.last=now;self.total+=n
        self.timing.append((tx,self.total))
        while len(self.timing)>2 and (tx-self.timing[0][0])&0xffffffff>1200000:
            self.timing.popleft()
        dt=(tx-self.timing[0][0])&0xffffffff
        if core==6 and dt>350000:
            rate_est=(self.total-self.timing[0][1])*1e6/dt
            self.rate+=.025*(min(58000,max(42000,rate_est))-self.rate)
        block=np.frombuffer(raw,dtype='<i2').reshape(-1,2).astype(np.float64)
        self.peak=max(self.peak,int(np.max(np.abs(block))))
        self.active+=int(np.any(block))
        # Count both software queues. The RTT includes the board poll interval.
        board_ms=(depth+n)*1000/self.rate
        buffered_ms=self.used*1000/self.rate+len(self.out.queue)*PERIOD*1000
        self.stats['fifo'].append(board_ms)
        self.stats['queue'].append(buffered_ms)
        if self.ready and self.stats['rtt']:
            self.stats['est'].append(board_ms+buffered_ms+self.stats['rtt'][-1]/2)
        if self.used+n>len(self.data) or buffered_ms>max(115,self.latency+65):
            if len(self.watermarks)<5:
                self.watermarks.append((round((now-self.start)/1e6,3),len(self.out.queue),self.used,round(self.out.max_gap,1)))
            self.over+=1;self.restart()
        # Mark each packet's first sample. Measure its actual time from recv
        # to WAVEHDR_DONE on a single PC clock (includes the rest of that block).
        prior=board_ms+self.stats['rtt'][-1]/2 if self.stats['rtt'] else None
        self.receipts.append([self.used,now,prior])
        self.data[self.used:self.used+n]=block
        self.used+=n
    def ramp_down(self):
        if np.any(self.prev):
            self.out.play(np.rint(self.prev*(1-self.ramp)).astype('<i2').tobytes())
        self.prev.fill(0)
    def restart(self):
        self.ramp_down()
        self.receipts.clear()
        self.was_queued=False
        self.offset=0.;self.used=0;self.ready=False;self.fade=True;self.dc=None
    def render(self,end=False):
        out=self.out
        if not self.ready:
            if not end and self.used<self.latency*self.rate/1000:return
            self.ready=True
        # WinMM can return multiple completed 5 ms headers in one callback.
        # Let it own the primed queue so it can play through scheduler jitter.
        if not end and self.was_queued and not out.queue:self.empty_events+=1
        self.was_queued=True
        while end or len(out.queue)<max(10,(self.latency+4)//5):
            hold=len(out.queue)*PERIOD+self.used/self.rate
            # Correct oscillator drift slowly. Never fill gaps with repeated audio.
            adjust=np.clip((hold-self.latency/1000)*.20,-.004,.004)
            step=self.rate/FS*(1+adjust)
            at=self.offset+self.index*step
            take=int(self.offset+BLOCK*step)
            if self.used<int(at[-1])+2 or take>self.used:
                if not out.queue and not end:
                    self.under+=1;self.restart()
                break
            i=at.astype(np.int32)
            frac=(at-i)[:,None]
            samples=self.data[i]*(1-frac)+self.data[i+1]*frac
            self.used-=take
            self.data[:self.used]=self.data[take:take+self.used]
            self.offset+=BLOCK*step-take
            # One-pole 20 Hz DC blocker, initialized from the first input.
            if self.dc is None:self.dc=samples[0].copy()
            diff=np.diff(samples,axis=0,prepend=self.dc[None,:])
            self.dc=samples[-1].copy()
            if self.fade:self.tail[:]=0
            y=decay*(np.cumsum(diff/decay,axis=0)+self.tail)
            self.tail=y[-1].copy()
            y*=self.volume
            if self.fade:
                y*=self.ramp;self.fade=False
            self.clips+=int(np.sum(np.abs(y)>32767))
            y=np.clip(y,-32767,32767)
            delta=np.diff(y,axis=0,prepend=self.prev[None,:])
            self.maxstep=max(self.maxstep,int(np.max(np.abs(delta))))
            self.spikes+=int(np.sum((np.abs(delta[1:])>16384)&(np.abs(delta[:-1]+delta[1:])<1024)))
            self.squares+=float(np.sum(y*y))
            self.frames+=BLOCK;self.rendered+=1
            self.prev=y[-1].copy()
            receipt=None
            while self.receipts and self.receipts[0][0]<take:
                _,rx,prior=self.receipts.popleft()
                if receipt is None:receipt=(self.stats,rx,prior)
            for item in self.receipts:item[0]-=take
            out.play(np.rint(y).astype('<i2').tobytes(),receipt)
        if end:self.ramp_down()
    def report(self,reason):
        return dict(core=NAMES[self.core],epoch=self.epoch,hz=round(self.rate,1),
          seconds=round((self.last-self.start)/1e6,3),packets=self.received,
          nonzero=self.active,raw_peak=self.peak,blocks=self.rendered,
          rms=round((self.squares/max(1,self.frames*2))**.5,1),
          lost=self.lost,late=self.late,fifo_lost=self.fifo,
          underrun=self.under,overrun=self.over,clipped=self.clips,
          max_step=self.maxstep,impulse_candidates=self.spikes,
          completion_gap_ms=self.out.max_gap,queue_empty=self.empty_events,overrun_detail=self.watermarks,
          ms={k:summary(v) for k,v in self.stats.items()},reason=reason)

decay=(np.exp(-2*np.pi*20/FS*np.arange(1,BLOCK+1)))[:,None]

def receive(args):
    out=Output()
    sock=socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET,socket.SO_RCVBUF,262144)
    sock.bind((PC,0))
    sock.settimeout(.002)
    start=timer()
    ping=status=0
    retired=collections.deque(maxlen=64)
    stream=None
    log=open(args.log,'a',encoding='utf-8') if args.log else None
    def close_stream(reason):
        nonlocal stream
        if not stream:return
        stream.render(True)
        # Wait for the queued tail only at STOP, never inside live rendering.
        deadline=time.monotonic()+.16
        while out.queue and time.monotonic()<deadline:
            out.poll();time.sleep(.001)
        report=stream.report(reason)
        print('END',json.dumps(report,separators=(',',':')),flush=True)
        if log:
            log.write(json.dumps(report)+'\n')
            log.flush()
        if reason=='end' or reason=='switch':retired.append(stream.epoch)
        stream=None
    print('FPGAer Audio v9 | 192.168.1.222:4258 | 48 kHz | Ctrl+C to close',flush=True)
    try:
        while not args.seconds or timer()-start<args.seconds*1e6:
            now=timer()
            out.poll()
            if now>=ping:
                try:sock.sendto(struct.pack('!4sI',b'A9P1',now&0xffffffff),PEER)
                except (ConnectionResetError,ConnectionRefusedError,OSError):pass
                ping=now+150000
            try:
                data,src=sock.recvfrom(2048)
            except (socket.timeout,ConnectionResetError,ConnectionRefusedError):
                data=b''
            now=timer()
            p=parse(data) if data and src==PEER else None
            if p and p[4] not in retired:
                core,kind,_,rate,epoch=p[:5]
                if stream and epoch!=stream.epoch and kind!=2:close_stream('switch')
                if stream is None and kind!=2:
                    stream=Stream(core,rate,epoch,out,args.buffer,args.gain,now)
                    print('START',NAMES[core],rate,epoch,flush=True)
                if stream and epoch==stream.epoch and core==stream.core:
                    if kind==2:close_stream('end')
                    else:stream.push(p,now)
            if stream:
                if now-stream.last>600000:close_stream('timeout')
                else:stream.render()
            if now>=status:
                if stream:
                    print(f'{NAMES[stream.core]}  RX {stream.received}  peak {stream.peak}  played {out.done}  lost {stream.lost}  underruns {stream.under}  fifo {stream.fifo}  estimated ms p50/p95/max {summary(stream.stats["est"])}',flush=True)
                else:print(f'Waiting for a game | {out.done} output blocks completed',flush=True)
                status=now+5000000
    except KeyboardInterrupt:pass
    finally:
        close_stream('close')
        out.close();sock.close()
        if log:log.close()
        print('CLOSED blocks',out.done,flush=True)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--seconds',type=int,default=0)
    parser.add_argument('--buffer',type=int,default=60,help='start buffering in milliseconds (35..90)')
    parser.add_argument('--gain',type=float,default=.75)
    parser.add_argument('--log',type=Path,help='write counters, never audio, to a JSONL file')
    parser.add_argument('--v8-md',action='store_true',help='listen to the previous v8 MD-only protocol')
    args=parser.parse_args()
    if not (35<=args.buffer<=90 and .01<=args.gain<=1 and args.seconds>=0):parser.error('invalid playback parameters')
    if args.v8_md:
        import md_audio
        md_audio.receive(args.seconds,False)
    else:receive(args)

if __name__=='__main__':main()
