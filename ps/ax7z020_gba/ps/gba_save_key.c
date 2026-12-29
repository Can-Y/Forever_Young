#include "gba_save_key.h"
typedef struct {uint32_t h[8];uint64_t bits;unsigned used;unsigned char block[64];} sha256;
static const uint32_t k[64]={
 0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
 0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
 0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
 0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
 0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
 0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
 0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
 0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2};
static uint32_t rotr(uint32_t x,unsigned n){return (x>>n)|(x<<(32-n));}
static void transform(sha256 *s){uint32_t w[64],a,b,c,d,e,f,g,h,t1,t2;unsigned i;
 for(i=0;i<16;i++)w[i]=((uint32_t)s->block[4*i]<<24)|((uint32_t)s->block[4*i+1]<<16)|((uint32_t)s->block[4*i+2]<<8)|s->block[4*i+3];
 for(i=16;i<64;i++)w[i]=(rotr(w[i-2],17)^rotr(w[i-2],19)^(w[i-2]>>10))+w[i-7]+(rotr(w[i-15],7)^rotr(w[i-15],18)^(w[i-15]>>3))+w[i-16];
 a=s->h[0];b=s->h[1];c=s->h[2];d=s->h[3];e=s->h[4];f=s->h[5];g=s->h[6];h=s->h[7];
 for(i=0;i<64;i++){t1=h+(rotr(e,6)^rotr(e,11)^rotr(e,25))+((e&f)^((~e)&g))+k[i]+w[i];t2=(rotr(a,2)^rotr(a,13)^rotr(a,22))+((a&b)^(a&c)^(b&c));h=g;g=f;f=e;e=d+t1;d=c;c=b;b=a;a=t1+t2;}
 s->h[0]+=a;s->h[1]+=b;s->h[2]+=c;s->h[3]+=d;s->h[4]+=e;s->h[5]+=f;s->h[6]+=g;s->h[7]+=h;
}
static void init(sha256 *s){static const uint32_t h[8]={0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19};unsigned i;for(i=0;i<8;i++)s->h[i]=h[i];s->used=0;s->bits=0;}
static void update(sha256 *s,const unsigned char *p,size_t n){size_t i;s->bits+=(uint64_t)n*8;for(i=0;i<n;i++){s->block[s->used++]=p[i];if(s->used==64){transform(s);s->used=0;}}}
static void finish(sha256 *s,unsigned char out[32]){unsigned i;s->block[s->used++]=0x80;if(s->used>56){while(s->used<64)s->block[s->used++]=0;transform(s);s->used=0;}while(s->used<56)s->block[s->used++]=0;for(i=0;i<8;i++)s->block[56+i]=(unsigned char)(s->bits>>(56-8*i));transform(s);for(i=0;i<8;i++){out[4*i]=(unsigned char)(s->h[i]>>24);out[4*i+1]=(unsigned char)(s->h[i]>>16);out[4*i+2]=(unsigned char)(s->h[i]>>8);out[4*i+3]=(unsigned char)s->h[i];}}
void gba_save_key_format(const unsigned char digest[32],char key[9]){static const char hex[]="0123456789ABCDEF";unsigned i;for(i=0;i<4;i++){key[2*i]=hex[digest[i]>>4];key[2*i+1]=hex[digest[i]&15];}key[8]=0;}
int gba_save_key_for_rom(const gba_save_key_ops *ops,uint32_t size,char key[9],unsigned char digest[32]){
 sha256 s;unsigned char chunk[512],tmp[32];char candidate[9];uint32_t off=0;unsigned i;int r;
 if(key)key[0]=0;
 if(digest)for(i=0;i<32;i++)digest[i]=0;
 if(!ops||!ops->read_at||!ops->claim||!key||!digest||!size)return -1;
 init(&s);while(off<size){size_t n=size-off;if(n>sizeof chunk)n=sizeof chunk;if(ops->read_at(ops->ctx,off,chunk,n))return -1;update(&s,chunk,n);off+=(uint32_t)n;}
 finish(&s,tmp);gba_save_key_format(tmp,candidate);r=ops->claim(ops->ctx,candidate,tmp);if(r!=0)return r==1?1:-1;
 for(i=0;i<9;i++)key[i]=candidate[i];
 for(i=0;i<32;i++)digest[i]=tmp[i];
 return 0;
}
