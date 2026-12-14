import json, matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
for f in ['Regular','Bold']: fm.fontManager.addfont('/usr/share/fonts/truetype/lato/Lato-%s.ttf'%f)
plt.rcParams.update({'font.family':'Lato','font.size':9.5})
d=json.load(open('v3.json',encoding='utf-8'))
kap=d['kap']; bt=d['bt']; lo=d['lo']; hi=d['hi']
G={'ch01','ch02','ch06','ch14'}; B={'ch36','ch37','ch38'}; L={'ch35','ch39','ch39b','ch40','ch41','ch42'}
order=sorted(range(len(kap)),key=lambda i:bt[i])
fig,ax=plt.subplots(figsize=(8,7))
for y,i in enumerate(order):
    c=kap[i]; col='#257de0' if c in G else '#f47230' if c in B else '#6a4ce2' if c in L else '#9a9a9a'
    ax.plot([lo[i],hi[i]],[y,y],color=col,lw=2,alpha=.45,solid_capstyle='round')
    ax.plot(bt[i],y,'o',color=col,ms=8,mec='white',mew=1.5)
ax.set_yticks(range(len(order))); ax.set_yticklabels(['kap. '+kap[i][2:].lstrip('0') for i in order])
ax.axvline(0,color='#bbb',lw=.8)
ax.set_xlabel('← číta sa ťažšie          slepé párové porovnania (Bradley–Terry, 80 % interval)          číta sa ľahšie →',color='#555')
for s in ('top','right','left'): ax.spines[s].set_visible(False)
ax.tick_params(axis='y',length=0); ax.grid(axis='x',color='#eee'); ax.set_axisbelow(True)
from matplotlib.lines import Line2D
h=[Line2D([],[],marker='o',ls='',color=c,ms=8,label=l) for c,l in [('#257de0','tvoje dobré (1, 2, 6, 14)'),('#f47230','tvoje ťažké (36, 37, 38)'),('#6a4ce2','ďalšie z konca knihy (35, 39 – 42)'),('#9a9a9a','stred knihy')]]
ax.legend(handles=h,loc='lower right',frameon=False)
ax.set_title('Ktoré úseky sa čítali ľahšie: 99 slepých porovnaní piatich čitateľov',loc='left',weight='bold',fontsize=11)
fig.tight_layout(); fig.savefig('poradie.png',dpi=110)
