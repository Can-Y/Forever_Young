"""Original pixel scenes rendered locally for 403 x 312 TV system cards."""
import io
import math
import random
from PIL import Image, ImageDraw, ImageFont, ImageColor

# ID, label, sky top and bottom, title shadow and fill
SCENES = (
    ('GB','翠岭松林','#a5c86b','#f5f9bb','#103e32','#f5ffca'),
    ('MD','霓虹公路','#180c51','#ff527a','#200a53','#f4fcff'),
    ('NES','朝阳云海','#c51d3f','#ff914f','#7d101e','#fff6d2'),
    ('GBA','星环轨道','#1f0a3d','#7644ba','#200c46','#fcf8ff'),
    ('SNES','雪山红日','#487dba','#e4dbed','#1b2756','#fffafa'),
    ('SMS','碧海风帆','#0377af','#72f3e9','#004878','#ffffed'),
    ('NEOGEO','黑金殿堂','#101525','#332641','#151223','#ffe68a'),
    ('GBC','彩虹积木','#32358c','#7958c1','#231958','#fffcec'),
    ('GG','荒漠峡谷','#ea4d46','#ffc477','#581c3c','#ffefbc'),
    ('SG-1000','蓝图电路','#071e44','#00598a','#021a35','#7cfff4'),
    ('CPS1','街机擂台','#230d30','#e82744','#400c22','#ffefae'),
    ('CPS15','黄铜机芯','#25132e','#924127','#2c1225','#ffe4ac'),
    ('CPS2','闪电风暴','#090b39','#175ac4','#121038','#ccffff'),
    ('PINK','樱花鸟居','#e17698','#ffd8cb','#702547','#fff5ed'),
    ('ICE','极光冰川','#051540','#147d86','#041b42','#efffff'),
)
NAMES=tuple(row[1] for row in SCENES)
DEFAULT={row[0]:i for i,row in enumerate(SCENES[:13])}


def recommendations(catalog,applied=None):
    """Assign every known system first, then use remaining scenes before repeating."""
    ids=sorted(e.id for e in catalog)
    assigned={key:i for key,i in (applied or {}).items() if key in ids}
    for key in ids:
        if key not in assigned and key in DEFAULT and DEFAULT[key] not in assigned.values():
            assigned[key]=DEFAULT[key]
    remaining=[i for i in range(len(SCENES)) if i not in assigned.values()]
    for key in ids:
        if key not in assigned:
            if not remaining:remaining=list(range(len(SCENES)))
            assigned[key]=remaining.pop(0)
    return assigned


def _scene(index):
    key,_,top,bottom,ink,_=SCENES[index]
    rng=random.Random(index)
    rand=rng.randrange
    image=Image.new('RGB',(202,156))
    d=ImageDraw.Draw(image)
    rect,poly,line=d.rectangle,d.polygon,d.line

    def circle(x,y,r,color):
        d.ellipse((x-r,y-r,x+r,y+r),fill=color)

    def stars(n):
        for _ in range(n):
            x,y=rand(202),rand(95)
            size=rand(12)==0
            line((x-size,y,x+size,y),'#fce4fc')
            line((x,y-size,x,y+size),'#fce4fc')

    def ridge(y,amp,color):
        points=[(x,int(y+amp*math.sin(x/13+index)+rand(-4,5))) for x in range(0,206,3)]
        poly([(0,156),*points,(202,156)],color)

    def cloud(x,y,color):
        for i,r in enumerate([4,7,10,6,3]):
            circle(x+i*7,y-r//2,r,color)
        rect((x-8,y,x+42,y+3),color)

    a,b=map(ImageColor.getrgb,(top,bottom))
    for y in range(156):
        t=min(1,(y//2)*2/100)
        line((0,y,201,y),tuple(round(u+(v-u)*t) for u,v in zip(a,b)))
    if key=='GB':
        circle(150,31,20,'#f5ffcc')
        for x,y in [(3,31),(67,14),(121,41)]:cloud(x,y,'#d8ed92')
        for x,y in [(12,57),(41,34),(75,67),(161,47),(199,65)]:
            poly([(x-52,113),(x,y),(x+57,113)],'#7cab54')
            poly([(x,y),(x+5,y+25),(x+45,111),(x+59,111)],'#588d4d')
            poly([(x,y),(x-12,y+18),(x-4,y+12),(x,y+17),(x+5,y+10),(x+17,y+20)],'#e7f49e')
        ridge(99,7,'#458453')
        for x in range(0,207,4):
            y=rand(79,105)+int(13*math.sin(x/10))
            for j in range(3):
                w=j+3
                poly([(x,y+j*6),(x-w,y+j*6+12),(x+w,y+j*6+12)],ink)
            rect((x-3,y+23,x+3,155),ink)
    elif key=='MD':
        stars(42)
        sun=image.copy()
        sd=ImageDraw.Draw(sun)
        sd.ellipse((65,12,137,84),'#ffca55')
        for y in range(13,85):
            if y<37 or (y-37)%7>min(4,(y-37)//10):
                image.paste(sun.crop((0,y,202,y+1)),(0,y))
        for x in range(0,202,5):
            y=rand(60,96)-int(abs(x-101)*.28)
            rect((x,y,x+6,96),'#341061')
            line((x,y,x+5,y),'#ff65b2')
            for j in range(y+3,93,4):
                if rand(2):line((x+2,j,x+3,j),'#72e3ff')
        rect((0,94,201,155),'#110e39')
        for x in range(-500,720,46):line((101,88,x,156),'#782597')
        for y in [96,98,101,106,114,126,144]:line((0,y,202,y),'#a62897')
        poly([(89,94),(113,94),(183,155),(19,155)],'#1b1145')
        for sign in [-1,1]:
            for k,col in [(12,'#fc55b4'),(9,'#6bcffb')]:
                line((101+k*sign,94,101+sign*(70+k),155),col,2)
        for y,h in [(96,2),(101,4),(111,7),(129,13)]:rect((100,y,102,y+h),'#ffcf89')
    elif key=='NES':
        for i in range(16):
            a=i*math.pi/8
            poly([(101,81)]+[(101+190*math.cos(v),81+190*math.sin(v)) for v in (a,a+.17)],'#ff6642')
        circle(101,76,47,'#ffb246')
        circle(101,76,41,'#ffe578')
        for j,color in enumerate(['#ff9973','#f87053','#bf2b40']):
            for x in range(-20,200,18):
                y=rand(73,84)+j*18+int(14*math.sin(x/50))
                circle(x,y,15,color)
                rect((x-10,y,x+10,156),color)
        for x,y in [(10,21),(140,32),(55,11)]:cloud(x,y,'#fff2ca')
    elif key=='GBA':
        stars(135)
        for x,y in [(22,26),(162,14),(48,93)]:line((x,y,x+19,y-10),'#b996ff')
        circle(140,75,49,'#5134ba')
        circle(145,69,45,'#a582ff')
        circle(151,61,36,'#bc9eff')
        for j,color in enumerate(['#ffb2cb','#ffe4ab','#fabddd']):
            points=[(137+82*math.cos(i/60)+j,77-31*math.cos(i/60)+13*math.sin(i/60)+j*2) for i in range(192)]
            line(points,color,2)
        circle(26,101,12,'#f998b6')
        circle(23,96,9,'#ffc9b8')
        ridge(135,6,'#271344')
    elif key=='SNES':
        circle(137,41,27,'#ff7772')
        for x,y in [(2,32),(62,21),(152,56)]:cloud(x,y,'#e3e7ff')
        poly([(-30,123),(77,31),(90,31),(210,126)],'#445291')
        poly([(84,33),(90,31),(210,126),(95,113)],'#2e376a')
        poly([(30,71),(77,31),(90,31),(138,70),(101,53),(103,66),(84,46),(68,63),(69,52)],'#f9f6ff')
        ridge(110,10,'#353669')
        for y,w in [(74,12),(87,17),(100,22)]:
            rect((163-w//2,y,163+w//2,y+17),'#ae344b')
            poly([(163,y-10),(163-w,y+2),(163-w-3,y),(163-w+1,y+5),(163+w,y+5),(163+w+4,y),(163+w,y+2)],ink)
        line((163,57,163,74),ink,2)
        ridge(127,9,ink)
    elif key=='SMS':
        circle(47,32,19,'#fffba4')
        for x,y in [(0,45),(96,16),(150,38)]:cloud(x,y,'#e7fffa')
        rect((0,89,201,155),'#0589bb')
        for _ in range(90):
            x,y=rand(202),rand(90,154)
            line((x,y,x+rand(3,15),y),'#28c7d3')
        poly([(148,49),(149,92),(123,92)],'#fffff4')
        poly([(152,60),(153,91),(176,91)],'#ff7158')
        poly([(120,95),(179,95),(170,104),(129,104)],ink)
        for j,c in enumerate(['#c3fff4','#007ba9','#005384']):
            for x in range(202):line((x,112+j*9+6*math.sin(x/13+j),x,156),c)
    elif key=='NEOGEO':
        for x in range(0,208,9):
            line((x,0,101+(x-101)*2,156),'#554052')
        for radius,col in [(57,'#ae7951'),(53,'#ffdb7a'),(49,'#826044')]:
            d.ellipse((101-radius,77-radius,101+radius,77+radius),outline=col,width=2)
        for side in [-1,1]:
            for i in range(6):
                x=101+side*(96-i*5)
                y=41+i*10
                poly([(x,y),(101+side*20,y+21),(101+side*19,y+28),(x+side*-7,y+10)],'#e1a948')
                line((x,y,101+side*20,y+21),'#fff4a2',2)
        poly([(101,27),(108,35),(101,44),(94,35)],'#fff4a2')
        for y in (10,145):line((9,y,192,y),'#e3b46a')
    elif key=='GBC':
        for y in range(0,156,18):
            for x in range(-8,210,18):
                if 35<y<92 and 17<x<173:continue
                if rand(4)==0:continue
                c=rng.choice(['#fe4878','#ffbd30','#36d590','#37a5ff','#a277ff'])
                rect((x,y,x+15,y+16),ink)
                rect((x,y,x+14,y+13),c)
                line((x+1,y+1,x+12,y+1),'#ffe8f0')
                line((x+1,y+1,x+1,y+9),'#ffe8f0')
    elif key=='GG':
        circle(80,52,30,'#ffe380')
        for x,y in [(0,45),(20,34),(50,84),(140,65),(179,45)]:
            poly([(x-12,114),(x,y),(x+15,y),(x+20,y+32),(x+38,114)],'#b14740')
            poly([(x,y),(x-13,114),(x+8,114),(x+6,y)],'#e57442')
        ridge(101,7,'#983441')
        for x,y in [(31,76),(154,98),(183,65)]:
            line((x,y,x,139),ink,6)
            line((x-8,y+8,x-8,y+18,x+8,y+18,x+8,y+4),ink,4)
        ridge(124,8,ink)
    elif key=='SG-1000':
        for x in range(0,204,8):line((x,0,x,156),'#144b72')
        for y in range(0,156,8):line((0,y,202,y),'#144b72')
        for i in range(24):
            x=i*9
            y=rand(12,49)
            if i%2:y=156-y
            line((x,0 if i%2==0 else 156,x,y,x+12,y+12),'#15dfca',2)
            circle(x+12,y+12,3,'#44e0e4')
            circle(x+12,y+12,1,ink)
        d.rounded_rectangle((18,43,183,99),8,fill=ink,outline='#55ffec',width=2)
    elif key=='CPS1':
        for x in (20,181):
            poly([(x-8,20),(x+8,20),(115 if x<100 else 86,120),(40 if x<100 else 163,120)],'#bd3153')
            for j in range(4):
                for k in range(2):
                    circle(x-9+6*j,15+k*6,2,'#fffcc7')
        for _ in range(400):
            x,y=rand(202),rand(78,121)
            circle(x,y,rand(1,4),rng.choice(['#651632','#941233','#350d24']))
        poly([(32,110),(169,110),(207,156),(-6,156)],'#f06251')
        for y,col in [(80,'#f03d41'),(91,'#fff0cf'),(102,'#35a4d8')]:
            line((0,y+21,32,y,169,y,202,y+21),col,2)
        for x in (30,169):
            rect((x-4,74,x+4,114),ink)
            rect((x-3,75,x,111),'#ef4c40')
        for y in (6,149):
            for x in range(0,202,10):
                poly([(x,y),(x+5,y),(x+1,y+5),(x-4,y+5)],'#fabc50')
    elif key=='CPS15':
        for x,y,r,n in [(22,23,36,17),(87,2,22,11),(167,33,40,19),(28,132,44,21),
                        (94,115,19,10),(185,137,59,27)]:
            for i in range(n):
                points=[]
                for fraction,radius in [(-.42,r-5),(-.25,r+2),(.25,r+2),(.42,r-5)]:
                    theta=2*math.pi*(i+fraction)/n
                    points.append((x+math.cos(theta)*radius,y+math.sin(theta)*radius))
                poly(points,'#c37838')
            for size,col in [(r-4,'#cb8241'),(r-7,'#ffca6d'),(r-9,'#8a3a23'),(r-11,ink),
                             (r//2,'#df9b51'),(r//2-3,'#64282b'),(r//4,ink)]:
                circle(x,y,size,col)
            for i in range(6):
                theta=math.pi*i/3
                line((x+math.cos(theta)*r*.45,y+math.sin(theta)*r*.45,
                      x+math.cos(theta)*(r-9),y+math.sin(theta)*(r-9)),'#db9d4b',3)
    elif key=='CPS2':
        for _ in range(120):
            x,y=rand(202),rand(156)
            line((x,y,x-8,y+6),'#3667c9')
        for j in range(5):
            points=[(j*52+rand(-15,20),0)]
            for k in range(8):
                x,y=points[-1]
                points.extend([(x+rand(-26,-10),y+rand(12,23)),(x+rand(-7,9),y+14)])
                if rand(2):line((x,y,x+17,y+9,x+12,y+14,x+25,y+23),'#76fffb')
            for color,width in [('#4264f5',7),('#4be6ff',4),('#ffffff',1)]:
                line(points,color,width)
        ridge(133,7,ink)
    elif key=='PINK':
        circle(101,52,37,'#ffeccc')
        ridge(97,8,'#bd5475')
        for x in [49,152]:rect((x,41,x+6,139),'#bf3042')
        rect((32,35,175,42),'#d12d48')
        rect((39,48,167,52),'#d12d48')
        poly([(23,26),(103,32),(186,26),(174,36),(31,36)],ink)
        ridge(130,8,ink)
        for _ in range(110):
            x,y=rand(202),rand(151)
            line((x,y,x+2,y-1),'#ffdfff',2)
    else:
        for x in range(202):
            y=45+16*math.sin(x/32)+6*math.sin(x/12)
            for j in range(30):
                d.point((x,int(y)-j),(20,224-j*6,185-j*2))
        stars(90)
        for x in range(-10,222,24):
            y=rand(78,112)
            poly([(x-32,141),(x,y),(x+38,141)],'#3d8cad')
            poly([(x,y),(x-5,132),(x+38,141)],'#203f72')
            poly([(x,y),(x-14,y+24),(x-3,y+15),(x+12,y+19)],'#b2fdfa')
        ridge(132,4,ink)
    return image.resize((403,312),Image.Resampling.NEAREST)


def render_cover(ident,index):
    """Generate an uncompressed BMP without any dependency on the SD card."""
    image=_scene(index)
    _,_,_,_,ink,fill=SCENES[index]
    draw=ImageDraw.Draw(image)
    if ident=="CPS15":ident="CPS1.5"
    size=98
    while True:
        try:font=ImageFont.truetype('arialbd.ttf',size)
        except OSError:font=ImageFont.load_default(size=size)
        if draw.textlength(ident,font=font)<=344 or size<=14:break
        size-=2
    for dy,fg,border in [(8,ink,ink),(0,fill,ink)]:
        draw.text((201,131+dy),ident,anchor='mm',font=font,fill=fg,
                  stroke_width=max(1,size//18),stroke_fill=border)
    out=io.BytesIO()
    image.save(out,'BMP')
    return out.getvalue()
