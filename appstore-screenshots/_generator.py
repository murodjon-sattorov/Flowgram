#!/usr/bin/env python3
# Flowgram App Store screenshots — 1284 x 2778, brand-green design.
import re, io, math
from PIL import Image, ImageDraw, ImageFont, ImageFilter

# ---------- config ----------
SS = 2                          # supersample factor
W, H = 1284, 2778
CW, CH = W*SS, H*SS
def S(v): return int(round(v*SS))

HEAD_F = "/usr/share/fonts/opentype/urw-base35/NimbusSans-Bold.otf"
BODY_F = "/usr/share/fonts/opentype/urw-base35/NimbusSans-Regular.otf"
def fh(px): return ImageFont.truetype(HEAD_F, S(px))
def fb(px): return ImageFont.truetype(BODY_F, S(px))

# brand palette
GREEN       = (18,178,90)
GREEN_LIGHT = (42,196,110)
GREEN_DEEP  = (7,150,83)
BG_TOP      = (44,206,118)
BG_BOT      = (8,108,62)
WHITE       = (255,255,255)
INK         = (22,24,28)
GRAY        = (138,143,153)
BUBBLE_IN   = (233,234,238)
SCREEN_BG   = (244,245,247)

PLANE_SVG = "/sessions/blissful-friendly-ramanujan/mnt/Flowgram-iOS/Telegram/Telegram-iOS/Telegram.icon/Assets/Plane.svg"

# ---------- plane logo from the real brand SVG ----------
def _plane_d():
    txt = open(PLANE_SVG).read()
    m = re.search(r'<path[^>]*\sd="([^"]+)"', txt)
    return m.group(1)

def plane_png(px, color=(255,255,255)):
    """Render the outlined brand plane filled with `color`, size px (final res)."""
    import cairosvg
    d = _plane_d()
    hexc = "#%02x%02x%02x" % color
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{S(px)}" height="{S(px)}" '
           f'viewBox="0 0 1024 1024"><path d="{d}" fill="{hexc}" fill-rule="evenodd"/></svg>')
    png = cairosvg.svg2png(bytestring=svg.encode())
    return Image.open(io.BytesIO(png)).convert("RGBA")

def logo_mark(diam):
    """Green disc + white plane = the app mark."""
    d = S(diam)
    img = Image.new("RGBA",(d,d),(0,0,0,0))
    dr = ImageDraw.Draw(img)
    # subtle vertical green gradient disc
    grad = Image.new("RGB",(1,d))
    for y in range(d):
        t=y/max(1,d-1)
        grad.putpixel((0,y),tuple(int(GREEN_LIGHT[i]+(GREEN_DEEP[i]-GREEN_LIGHT[i])*t) for i in range(3)))
    grad = grad.resize((d,d))
    mask = Image.new("L",(d,d),0)
    ImageDraw.Draw(mask).ellipse([0,0,d-1,d-1],fill=255)
    img.paste(grad,(0,0),mask)
    pl = plane_png(int(diam*0.52))
    img.alpha_composite(pl,((d-pl.width)//2,(d-pl.height)//2))
    return img

# ---------- helpers ----------
def vgradient(w,h,c0,c1):
    base = Image.new("RGB",(1,h))
    for y in range(h):
        t=y/max(1,h-1)
        base.putpixel((0,y),tuple(int(c0[i]+(c1[i]-c0[i])*t) for i in range(3)))
    return base.resize((w,h))

def rounded_mask(w,h,r):
    m=Image.new("L",(w,h),0)
    ImageDraw.Draw(m).rounded_rectangle([0,0,w-1,h-1],radius=r,fill=255)
    return m

def wrap(draw,text,font,maxw):
    words=text.split(); lines=[]; cur=""
    for wd in words:
        t=(cur+" "+wd).strip()
        if draw.textlength(t,font=font)<=maxw: cur=t
        else:
            if cur: lines.append(cur)
            cur=wd
    if cur: lines.append(cur)
    return lines

def draw_text_center(draw,cx,y,text,font,fill,ls=0):
    w=draw.textlength(text,font=font)
    draw.text((cx-w/2,y),text,font=font,fill=fill)
    asc,desc=font.getmetrics()
    return y+asc+desc+ls

# ---------- background with glow + sparkles ----------
def make_background():
    img = vgradient(CW,CH,BG_TOP,BG_BOT).convert("RGBA")
    # radial glow behind phone (upper-center)
    glow=Image.new("RGBA",(CW,CH),(0,0,0,0))
    gd=ImageDraw.Draw(glow)
    cx,cy=CW//2,S(1020)
    rad=S(760)
    gd.ellipse([cx-rad,cy-rad,cx+rad,cy+rad],fill=(180,255,210,120))
    glow=glow.filter(ImageFilter.GaussianBlur(S(150)))
    img.alpha_composite(glow)
    # darken bottom a touch for depth
    vig=Image.new("RGBA",(CW,CH),(0,0,0,0))
    vd=ImageDraw.Draw(vig)
    vd.rectangle([0,int(CH*0.72),CW,CH],fill=(0,40,20,60))
    vig=vig.filter(ImageFilter.GaussianBlur(S(120)))
    img.alpha_composite(vig)
    # sparkles
    spk=Image.new("RGBA",(CW,CH),(0,0,0,0))
    sd=ImageDraw.Draw(spk)
    pts=[(0.16,0.10,16),(0.82,0.08,12),(0.27,0.20,9),(0.74,0.18,18),(0.10,0.30,8),
         (0.90,0.27,10),(0.50,0.07,11),(0.63,0.22,7),(0.36,0.27,6),(0.88,0.40,9)]
    for fx,fy,r in pts:
        x,y=int(CW*fx),int(CH*fy); rr=S(r)
        sd.ellipse([x-rr,y-rr,x+rr,y+rr],fill=(255,255,255,210))
        # 4-point twinkle
        sd.line([x-rr*3,y,x+rr*3,y],fill=(255,255,255,90),width=S(2))
        sd.line([x,y-rr*3,x,y+rr*3],fill=(255,255,255,90),width=S(2))
    spk=spk.filter(ImageFilter.GaussianBlur(S(0.6)))
    img.alpha_composite(spk)
    return img

# ---------- caption (headline + subline) with soft shadow ----------
def draw_caption(img,headline,sub):
    d=ImageDraw.Draw(img)
    cx=CW//2
    # logo mark on top
    mark=logo_mark(120)
    img.alpha_composite(mark,(cx-mark.width//2,S(140)))
    # headline
    hf=fh(94)
    lines=wrap(d,headline,hf,CW-S(150))
    # shadow layer
    sh=Image.new("RGBA",(CW,CH),(0,0,0,0))
    sd=ImageDraw.Draw(sh)
    y=S(345)
    asc,desc=hf.getmetrics(); lh=asc+desc+S(6)
    for ln in lines:
        w=sd.textlength(ln,font=hf)
        sd.text((cx-w/2,y),ln,font=hf,fill=(2,40,22,170))
        y+=lh
    sh=sh.filter(ImageFilter.GaussianBlur(S(7)))
    img.alpha_composite(sh,(0,S(8)))
    # headline white
    y=S(345)
    for ln in lines:
        w=d.textlength(ln,font=hf)
        d.text((cx-w/2,y),ln,font=hf,fill=WHITE)
        y+=lh
    # subline
    sf=fb(45)
    y+=S(14)
    for ln in wrap(d,sub,sf,CW-S(220)):
        w=d.textlength(ln,font=sf)
        d.text((cx-w/2,y),ln,font=sf,fill=(255,255,255,235))
        sa,sd2=sf.getmetrics(); y+=sa+sd2+S(4)
    return y

# ================= app-screen renderers (local coords) =================
def new_screen(w,h):
    s=Image.new("RGBA",(w,h),SCREEN_BG+(255,))
    return s,ImageDraw.Draw(s)

def status_bar(d,w):
    d.text((S(46),S(34)),"9:41",font=fh(31),fill=INK)
    # right: signal, wifi, battery (simple)
    bx=w-S(150); by=S(40)
    for i in range(4):
        bh=S(10+i*6)
        d.rounded_rectangle([bx+i*S(16),by+S(28)-bh,bx+i*S(16)+S(10),by+S(28)],radius=S(3),fill=INK)
    # battery
    d.rounded_rectangle([w-S(78),by+S(8),w-S(30),by+S(34)],radius=S(6),outline=INK,width=S(3))
    d.rectangle([w-S(28),by+S(15),w-S(24),by+S(27)],fill=INK)
    d.rounded_rectangle([w-S(74),by+S(12),w-S(46),by+S(30)],radius=S(3),fill=INK)

def avatar(d,cx,cy,r,col1,col2,initial=None,plane=False,img=None):
    # gradient disc
    dd=2*r
    disc=Image.new("RGBA",(dd,dd),(0,0,0,0))
    g=vgradient(dd,dd,col1,col2).convert("RGBA")
    m=Image.new("L",(dd,dd),0); ImageDraw.Draw(m).ellipse([0,0,dd-1,dd-1],fill=255)
    disc.putalpha(0); disc.paste(g,(0,0),m)
    img.alpha_composite(disc,(cx-r,cy-r))
    if plane:
        pl=plane_png(int(r*1.05/SS))
        img.alpha_composite(pl,(cx-pl.width//2,cy-pl.height//2))
    elif initial:
        f=fh(int(r*0.9/SS))
        w=d.textlength(initial,font=f); asc,desc=f.getmetrics()
        d.text((cx-w/2,cy-(asc+desc)/2+S(2)),initial,font=f,fill=WHITE)

def checks(d,x,y,col):
    d.line([x,y+S(8),x+S(8),y+S(16),x+S(22),y-S(2)],fill=col,width=S(3),joint="curve")
    d.line([x+S(10),y+S(8),x+S(18),y+S(16),x+S(32),y-S(2)],fill=col,width=S(3),joint="curve")

def bubble(img,d,side,top,text,maxw=520):
    f=fb(33); pad=S(26)
    lines=wrap(d,text,f,S(maxw)-2*pad)
    asc,desc=f.getmetrics(); lh=asc+desc+S(4)
    tw=max(d.textlength(l,font=f) for l in lines)
    bw=int(tw)+2*pad; bh=lh*len(lines)+2*pad-S(4)
    scr_w=img.width
    if side=="in":
        x0=S(28)
    else:
        x0=scr_w-S(28)-bw
    col=BUBBLE_IN if side=="in" else GREEN
    tcol=INK if side=="in" else WHITE
    r=S(34)
    d.rounded_rectangle([x0,top,x0+bw,top+bh],radius=r,fill=col)
    yy=top+pad-S(2)
    for l in lines:
        d.text((x0+pad,yy),l,font=f,fill=tcol); yy+=lh
    if side=="out":
        checks(d,x0+bw-S(46),top+bh-S(30),(220,255,235))
    return top+bh+S(22)

def header_chat(img,d,w,name,status,green_status=True):
    # back chevron
    gx=S(34); gy=S(168)
    d.line([gx+S(18),gy-S(20),gx,gy,gx+S(18),gy+S(20)],fill=GREEN,width=S(5),joint="curve")
    avatar(d,S(112),S(168),S(46),GREEN_LIGHT,GREEN_DEEP,initial=name[0],img=img)
    d.text((S(186),S(128)),name,font=fh(38),fill=INK)
    d.text((S(186),S(186)),status,font=fb(29),fill=GREEN if green_status else GRAY)
    # call + video icons (right)
    vx=w-S(86)
    d.rounded_rectangle([vx,S(150),vx+S(56),S(186)],radius=S(10),outline=GREEN,width=S(4))
    d.polygon([(vx+S(56),S(156)),(vx+S(80),S(150)),(vx+S(80),S(186)),(vx+S(56),S(180))],fill=GREEN)
    # hairline
    d.line([0,S(244),w,S(244)],fill=(225,227,232),width=S(2))

def input_bar(img,d,w,h):
    top=h-S(150)
    d.rectangle([0,top,w,h],fill=WHITE)
    d.line([0,top,w,top],fill=(228,230,235),width=S(2))
    d.rounded_rectangle([S(28),top+S(34),w-S(150),h-S(34)],radius=S(40),fill=(238,240,244))
    d.text((S(64),top+S(56)),"Message",font=fb(33),fill=GRAY)
    # send
    cx=w-S(86); cy=(top+h)//2
    r=S(50)
    disc=Image.new("RGBA",(2*r,2*r),(0,0,0,0))
    g=vgradient(2*r,2*r,GREEN_LIGHT,GREEN_DEEP).convert("RGBA")
    m=Image.new("L",(2*r,2*r),0); ImageDraw.Draw(m).ellipse([0,0,2*r-1,2*r-1],fill=255)
    disc.paste(g,(0,0),m)
    pl=plane_png(int(r*1.15/SS))
    disc.alpha_composite(pl,(r-pl.width//2,r-pl.height//2))
    img.alpha_composite(disc,(cx-r,cy-r))

def lock_pill(img,d,w,y):
    txt="Messages are end-to-end encrypted"
    f=fb(27); tw=d.textlength(txt,font=f)
    pad=S(28); lk=S(30)
    bw=int(tw)+2*pad+lk+S(12); x0=(w-bw)//2
    d.rounded_rectangle([x0,y,x0+bw,y+S(58)],radius=S(29),fill=(214,236,222))
    # mini lock
    lx=x0+pad; ly=y+S(16)
    d.rounded_rectangle([lx,ly+S(10),lx+S(22),ly+S(30)],radius=S(4),fill=GREEN_DEEP)
    d.arc([lx+S(3),ly,lx+S(19),ly+S(22)],180,360,fill=GREEN_DEEP,width=S(4))
    d.text((lx+lk+S(10),y+S(14)),txt,font=f,fill=GREEN_DEEP)

def render_conversation(w,h,privacy=False):
    img,d=new_screen(w,h)
    status_bar(d,w)
    header_chat(img,d,w,"Aziza Karimova","online")
    y=S(290)
    if privacy:
        lock_pill(img,d,w,y); y+=S(96)
    y=bubble(img,d,"in",y,"Hey! Are we still on for today?")
    y=bubble(img,d,"out",y,"Absolutely. Leaving in five minutes.")
    y=bubble(img,d,"in",y,"Perfect, I will grab us a table by the window.")
    y=bubble(img,d,"out",y,"You are the best. See you soon!")
    y=bubble(img,d,"in",y,"Just sent you the photos from last week.")
    input_bar(img,d,w,h)
    return img

def render_chatlist(w,h):
    img,d=new_screen(w,h)
    img.paste(WHITE,(0,0,w,S(250)))
    status_bar(d,w)
    d.text((S(40),S(120)),"Chats",font=fh(60),fill=INK)
    # compose icon
    cx=w-S(86)
    d.rounded_rectangle([cx-S(6),S(120),cx+S(46),S(172)],radius=S(10),outline=GREEN,width=S(4))
    d.line([cx+S(30),S(112),cx+S(54),S(136)],fill=GREEN,width=S(6))
    rows=[
        ("Aziza Karimova","See you soon!","9:41",2,(GREEN_LIGHT,GREEN_DEEP),"A",False),
        ("Family","Mom: Don't forget dinner","9:12",4,((46,196,160),(12,150,120)),"F",False),
        ("Saved Messages","Photo","Mon",0,(GREEN_LIGHT,GREEN_DEEP),None,True),
        ("Work Team","Davron: Ship it today","Mon",0,((60,170,120),(20,120,90)),"W",False),
        ("Dilnoza","Thank you!","Sun",0,((40,200,150),(10,150,110)),"D",False),
        ("Sardor","Voice message","Sun",0,((52,190,110),(16,140,80)),"S",False),
        ("Travel Plans","Let's book the tickets","Sat",0,((48,200,140),(14,150,100)),"T",False),
    ]
    y=S(270); rh=S(150)
    for name,msg,t,unread,(c1,c2),ini,plane in rows:
        cy=y+rh//2
        avatar(d,S(86),cy,S(52),c1,c2,initial=ini,plane=plane,img=img)
        d.text((S(166),y+S(30)),name,font=fh(37),fill=INK)
        d.text((S(166),y+S(86)),msg,font=fb(31),fill=GRAY)
        tw=d.textlength(t,font=fb(27))
        d.text((w-S(40)-tw,y+S(34)),t,font=fb(27),fill=GRAY)
        if unread:
            bd=str(unread); f=fh(27); bw=d.textlength(bd,font=f)
            r=S(24); bx=w-S(40)-r*2
            d.rounded_rectangle([bx,y+S(80),bx+max(r*2,int(bw)+S(20)),y+S(80)+r*2],radius=r,fill=GREEN)
            d.text((bx+(max(r*2,int(bw)+S(20))-bw)/2,y+S(84)),bd,font=f,fill=WHITE)
        d.line([S(166),y+rh,w,y+rh],fill=(234,236,240),width=S(2))
        y+=rh
    return img

# ---------- place phone on background ----------
def place_phone(bg,screen_img):
    PW,PH=S(820),S(1776)
    px=(CW-PW)//2; py=S(884)
    # drop shadow
    sh=Image.new("RGBA",(CW,CH),(0,0,0,0))
    ImageDraw.Draw(sh).rounded_rectangle([px,py+S(20),px+PW,py+PH+S(20)],radius=S(118),fill=(0,30,15,150))
    sh=sh.filter(ImageFilter.GaussianBlur(S(40)))
    bg.alpha_composite(sh)
    # body
    body=Image.new("RGBA",(PW,PH),(0,0,0,0))
    ImageDraw.Draw(body).rounded_rectangle([0,0,PW-1,PH-1],radius=S(118),fill=(12,12,14,255))
    bg.alpha_composite(body,(px,py))
    # screen
    bez=S(18)
    sw,sh2=PW-2*bez,PH-2*bez
    scr=screen_img.resize((sw,sh2))
    m=rounded_mask(sw,sh2,S(100))
    bg.paste(scr,(px+bez,py+bez),m)
    # dynamic island
    iw,ih=S(250),S(64)
    ix=(CW-iw)//2; iy=py+bez+S(26)
    ImageDraw.Draw(bg).rounded_rectangle([ix,iy,ix+iw,iy+ih],radius=ih//2,fill=(8,8,10,255))
    # subtle screen edge highlight
    hl=Image.new("RGBA",(CW,CH),(0,0,0,0))
    ImageDraw.Draw(hl).rounded_rectangle([px,py,px+PW,py+PH],radius=S(118),outline=(255,255,255,40),width=S(3))
    bg.alpha_composite(hl)
    return bg

# ---------- build one ----------
def build(headline,sub,kind,outname):
    bg=make_background()
    if kind=="chatlist":
        screen=render_chatlist(S(784),S(1740))
    elif kind=="privacy":
        screen=render_conversation(S(784),S(1740),privacy=True)
    else:
        screen=render_conversation(S(784),S(1740))
    bg=place_phone(bg,screen)
    draw_caption(bg,headline,sub)
    final=bg.convert("RGB").resize((W,H),Image.LANCZOS)
    final.save(outname,"PNG")
    print("saved",outname,final.size)

SHOTS=[
    ("Chat at the speed of thought","Lightning-fast messaging with zero lag.","conversation","flowgram_shot_1.png"),
    ("Your whole world, one flow","All your chats and calls, beautifully together.","chatlist","flowgram_shot_2.png"),
    ("Private by design","End-to-end encryption keeps every message yours.","privacy","flowgram_shot_3.png"),
]
if __name__=="__main__":
    for hl,sb,k,out in SHOTS:
        build(hl,sb,k,out)
