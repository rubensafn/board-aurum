#!/usr/bin/env python3
"""LEGENDA EM PORTUGUES em video de produtora gringa (regra: BOARD-ARTES, Video em ingles).
Uso: python3 legendar.py legendas.json      (pip install opencv-python-headless pillow numpy)
{"in":"video.mp4","out":"video_pt.mp4","y":1416,"tamanho":56,
 "legendas":[{"ini":3.13,"fim":4.65,"linhas":["Me dá isso aqui."],"apagar":[230,1300,850,1490]}]}
- ini/fim em segundos. linhas: 1 ou 2. y = linha de base da ULTIMA linha.
- apagar (opcional) = caixa [x0,y0,x1,y1] onde esta a legenda em INGLES queimada: ela some e a nossa entra.
  ini/fim tem que cobrir exatamente os quadros em que o ingles aparece.
"""
import cv2,numpy as np,subprocess,sys,json,glob
from PIL import Image,ImageDraw,ImageFont,ImageFilter
J=json.load(open(sys.argv[1]));S=J['in']
F=(glob.glob('/usr/share/fonts/**/OpenSans?wdth*wght*.ttf',recursive=True)+glob.glob('/usr/share/fonts/**/OpenSans-SemiBold.ttf',recursive=True))[0]
c=cv2.VideoCapture(S);W,H=int(c.get(3)),int(c.get(4))
rate=subprocess.check_output(['ffprobe','-v','error','-select_streams','v','-show_entries','stream=r_frame_rate','-of','csv=p=0',S],text=True).strip()
n,d=map(int,rate.split('/'));fps=n/d;size=J.get('tamanho',56 if H>W else 54);f=ImageFont.truetype(F,size)
if 'wdth' in F: f.set_variation_by_axes([600,100])
def camada(L,y):
    s=Image.new('RGBA',(W,H),(0,0,0,0))
    for ps in (0,1):
        q=ImageDraw.Draw(s)
        for i,l in enumerate(L):
            if f.getlength(l)>W*.84: sys.exit('LINHA LARGA DEMAIS, quebrar em 2: '+l)
            q.text((W/2+(ps==0),y-(len(L)-1-i)*int(size*1.38)+2*(ps==0)),l,font=f,fill=(0,0,0,255) if ps==0 else (255,)*4,anchor='ms')
        if ps==0: s=s.filter(ImageFilter.GaussianBlur(4))
    b=s.getbbox();o=np.asarray(s.crop(b)).astype(np.float32);return b,o[...,2::-1],o[...,3:]/255
def mascara(a,b,x):
    c=cv2.VideoCapture(S);c.set(1,a);R=[]
    for _ in range(a,b+1):
        ok,fr=c.read()
        if ok: R.append(fr[x[1]:x[3],x[0]:x[2]])
    m=np.median(np.array(R[::max(1,len(R)//25)]),0).astype(np.uint8).min(2)
    k=cv2.morphologyEx(m,cv2.MORPH_TOPHAT,np.ones((25,25)))>60
    return cv2.dilate(k.astype(np.uint8)*255,cv2.getStructuringElement(2,(17,17)))
C=[]
for l in J['legendas']:
    a,b=round(l['ini']*fps),round(l['fim']*fps);x=l.get('apagar')
    C.append((a,b,x,mascara(a,b,x) if x else None,camada(l['linhas'],l.get('y',J.get('y',round(H*(.7375 if H>W else .896)))))))
p=subprocess.Popen(['ffmpeg','-v','error','-y','-f','rawvideo','-pix_fmt','bgr24','-s',f'{W}x{H}','-r',rate,'-i','-','-i',S,'-map','0:v','-map','1:a?','-c:a','copy','-c:v','libx264','-crf','16','-preset','medium','-pix_fmt','yuv420p','-colorspace','bt709','-color_primaries','bt709','-color_trc','bt709','-movflags','+faststart',J['out']],stdin=subprocess.PIPE)
i=0
while 1:
    ok,fr=c.read()
    if not ok:break
    for a,b,x,m,(B,rgb,al) in C:
        if a<=i<=b:
            if x: fr[x[1]:x[3],x[0]:x[2]]=cv2.inpaint(fr[x[1]:x[3],x[0]:x[2]],m,5,cv2.INPAINT_TELEA)
            r=fr[B[1]:B[3],B[0]:B[2]];fr[B[1]:B[3],B[0]:B[2]]=(r*(1-al)+rgb*al).round().astype(np.uint8)
    p.stdin.write(fr.tobytes());i+=1
p.stdin.close();sys.exit(p.wait())
