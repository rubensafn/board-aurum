"""Molde NOTÍCIA do AURUM (padrão do BOARD-ARTES). Gera as 3 versões (B DESTAQUE · C FILETES · D ESQUERDA)
em STORY 1080x1920 e FEED 1080x1440 a partir de noticia.json. Precisa de: playwright (chromium), internet (Google Fonts).
Uso: python3 noticia.py noticia.json saida/
noticia.json = {"slug":"DOUTOR_DESTINO_RANKING","close":"a/close.jpg","poster":"a/poster.jpg","logo":"a/logo.png","au":"a/au.svg",
 "selo":"PRÉ-VENDA",                      # pílula pequena acima da manchete ("" = sem)
 "B":{"t1":"O BRASIL ESTÁ EM","big":"2º LUGAR","t2":"NO RANKING MUNDIAL"},
 "C":{"rotulo":"RANKING MUNDIAL","h1":"BRASIL EM 2º","h2":"LUGAR NO MUNDO"},
 "D":{"t1":"O BRASIL ESTÁ EM","big":"2º LUGAR","t2":"NO RANKING MUNDIAL"}}
- "Nº" vira número com o ordinal alinhado pelo topo. Texto NUNCA é cortado: linha grande demais diminui a fonte até caber;
  no D, t1/t2 podem ser texto corrido (quebram em várias linhas e a fonte diminui até caber na área).
- AU + aurumcinema.com.br = o mesmo rodapé da Temporada Áurea / Programação V2 (não mexer)."""
import json, os, re, sys, shutil
from playwright.sync_api import sync_playwright
HERE=os.path.dirname(os.path.abspath(__file__))
BASE=open(os.path.join(HERE,'base.html')).read()
COMMON='''
#stack{position:absolute;left:0;width:1080px;top:var(--st);bottom:var(--sb);display:flex;flex-direction:column;align-items:center}
#stack.l{left:96px;width:888px;align-items:flex-start}
#stack .sp{flex:1}
.fit{white-space:nowrap;max-width:100%}
.wrap{white-space:normal;max-width:100%}
#stack.l .wrap{text-align:left} #stack:not(.l) .wrap{text-align:center}
.num{position:relative;display:inline-block;line-height:1}
.num .o{position:absolute;left:100%;line-height:1;display:block}
.num .o i{font-style:normal;display:block;line-height:1}
.num .o u{display:block;height:.075em;margin-top:.04em;background:currentColor;border-radius:.04em}
.num,.h1,.big{font-variant-numeric:lining-nums;letter-spacing:.01em}
.cream{color:#FFF3DF;text-shadow:0 2px 14px rgba(0,0,0,.6)}
.k{margin-top:var(--gk)}
'''
M={'B':('''.t1{margin-top:46px;font:700 50px/1.12 "Playfair Display";letter-spacing:.16em}
.big{margin-top:22px;font:400 168px/1 "DM Serif Display"}
.t2{margin-top:26px;font:700 50px/1.12 "Playfair Display";letter-spacing:.16em}''','''<img id="logo" src="{logo}" style="width:600px">{selo}
<div class="t1 cream fit">{t1}</div><div class="big gold fit">{big}</div><div class="t2 cream fit">{t2}</div><div class="sp"></div>{foot}''',False),
'C':('''.rule{display:flex;align-items:center;gap:26px;margin-top:48px;max-width:100%}
.rule .ln{width:150px;flex:none}
.rule span{font:700 30px/1 "Libre Caslon Text";letter-spacing:.34em;padding-left:.34em;white-space:nowrap}
.h1{margin-top:34px;font:400 112px/1 "DM Serif Display"}
.h2{margin-top:30px;font:700 54px/1.12 "Playfair Display";letter-spacing:.1em}''','''<img id="logo" src="{logo}" style="width:640px">{selo}
<div class="rule"><div class="ln"></div><span class="cream">{rotulo}</span><div class="ln"></div></div>
<div class="h1 gold fit">{h1}</div><div class="h2 cream wrap">{h2}</div><div class="sp"></div>{foot}''',False),
'D':('''#pill{left:96px!important;transform:none!important}
.t1{margin-top:44px;font:700 52px/1.15 "Playfair Display";letter-spacing:.12em}
.big{margin-top:20px;font:400 150px/1 "DM Serif Display"}
.t2{margin-top:24px;font:700 52px/1.15 "Playfair Display";letter-spacing:.12em}
.lnl{width:560px;height:2px;margin-top:48px;background:linear-gradient(90deg,rgba(247,178,104,.95),transparent)}''','''<img id="logo" src="{logo}" style="width:{lw}px">{selo}
<div class="t1 cream wrap">{t1}</div><div class="big gold fit">{big}</div><div class="t2 cream wrap">{t2}</div><div class="lnl"></div><div class="sp"></div>{foot}''',True)}
NOME={'B':'DESTAQUE','C':'FILETES','D':'ESQUERDA'}
FMT={'STORY':dict(H=1920,st=960,sb=120,pill=168,css=''),
     'FEED':dict(H=1440,st=540,sb=70,pill=64,css='''#p1{left:-40px!important;top:-380px!important;width:1160px!important;height:1740px!important}
#p2{left:-80px!important;top:-260px!important;width:1240px!important;height:1860px!important;object-position:50% 0;-webkit-mask-image:linear-gradient(180deg,#000 0%,#000 30%,rgba(0,0,0,.5) 40%,transparent 50%)!important}
#fade{background:linear-gradient(180deg,rgba(7,5,4,.55) 0%,rgba(7,5,4,0) 9%,rgba(7,5,4,0) 36%,rgba(7,5,4,.8) 50%,#070504 60%,#070504 100%)!important}''')}
JS='''<script>document.fonts.ready.then(()=>{const c=document.createElement('canvas').getContext('2d');
const st=document.getElementById('stack');
// 1) linha única maior que a área: diminui até caber (nunca corta)
st.querySelectorAll('.fit').forEach(e=>{let f=parseFloat(getComputedStyle(e).fontSize);while(e.scrollWidth>st.clientWidth&&f>20){f-=2;e.style.fontSize=f+'px';}});
// 2) texto corrido / tudo junto passou da área: diminui os textos .wrap e .fit até o rodapé caber
const over=()=>{const sp=st.querySelector('.sp');return sp&&sp.getBoundingClientRect().height<40;};
let k=0;while(over()&&k<60){st.querySelectorAll('.wrap,.fit').forEach(e=>{e.style.fontSize=(parseFloat(getComputedStyle(e).fontSize)*.97)+'px';});k++;}
// 3) ordinal: topo do "o" = topo do número (métrica real da fonte)
document.querySelectorAll('.num').forEach(n=>{const cs=getComputedStyle(n),fs=parseFloat(cs.fontSize),ff=cs.fontFamily,fw=cs.fontWeight;
 c.font=fw+' '+fs+'px '+ff; const m=c.measureText(n.dataset.d), asc=m.fontBoundingBoxAscent,des=m.fontBoundingBoxDescent, top2=(fs-(asc+des))/2+asc-m.actualBoundingBoxAscent;
 const o=n.querySelector('.o'), ofs=fs*.4; o.style.fontSize=ofs+'px'; c.font=fw+' '+ofs+'px '+ff; const mo=c.measureText('o');
 const otop=(ofs-(mo.fontBoundingBoxAscent+mo.fontBoundingBoxDescent))/2+mo.fontBoundingBoxAscent-mo.actualBoundingBoxAscent;
 o.style.top=(top2-otop)+'px'; o.style.marginLeft=(fs*.03)+'px'; n.style.marginRight=(ofs*.62)+'px'; });
document.body.dataset.ok=1;});</script>'''
def ordn(t): return re.sub(r'(\d+)º',lambda m:f'<span class="num" data-d="{m.group(1)}">{m.group(1)}<span class="o"><i>o</i><u></u></span></span>',t)
def main():
    spec=json.load(open(sys.argv[1])); out=sys.argv[2]; os.makedirs(out,exist_ok=True)
    jd=os.path.dirname(os.path.abspath(sys.argv[1])); fp=lambda k:'file://'+os.path.join(jd,spec[k])
    foot=f'<div class="line"><div id="au"><img src="{fp("au")}"></div><div id="url" class="glass"><b>aurumcinema</b>.com.br</div></div>'
    selo=f'<div class="k glass">{spec["selo"]}</div>' if spec.get('selo') else ''
    res=[]
    with sync_playwright() as p:
        px=os.environ.get('HTTPS_PROXY'); b=p.chromium.launch(proxy={'server':px} if px else None,args=['--ignore-certificate-errors'])
        for fmt,F in FMT.items():
            for k,(css,body,esq) in M.items():
                t={x:ordn(v) for x,v in spec[k].items()}
                html=BASE.replace('height:1920px',f'height:{F["H"]}px').replace('a/p1.jpg',fp('poster')).replace('a/p2.jpg',fp('close')).replace('#pill{top:168px',f'#pill{{top:{F["pill"]}px')
                pill='<div id="pill" class="ab sel'+('' if esq else ' cx')+'">NOTÍCIA</div>'
                bd=body.format(logo=fp('logo'),selo=selo,foot=foot,lw=580 if fmt=='STORY' else 520,**t)
                html=html.replace('%CSS%',f':root{{--st:{F["st"]}px;--sb:{F["sb"]}px;--gk:{60 if fmt=="STORY" else 48}px}}'+COMMON+css+F['css']).replace('%BODY%',pill+f'<div id="stack" class="{"l" if esq else ""}">{bd}</div>'+JS)
                hf=os.path.join(out,'_tmp.html'); open(hf,'w').write(html); pg=b.new_page(viewport={'width':1080,'height':F['H']},ignore_https_errors=True); pg.goto('file://'+os.path.abspath(hf)); pg.wait_for_selector('body[data-ok]',timeout=30000); pg.wait_for_timeout(500)
                f=os.path.join(out,f'NOTICIA_{spec["slug"]}_{k}_{NOME[k]}_{fmt}_1080X{F["H"]}.jpg'); pg.screenshot(path=f,type='jpeg',quality=92); pg.close(); res.append(f); print('ok',f)
        b.close()
    os.remove(os.path.join(out,'_tmp.html'))
if __name__=='__main__': main()
