import json, matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
for f in ['Regular','Bold']: fm.fontManager.addfont('/usr/share/fonts/truetype/lato/Lato-%s.ttf'%f)
plt.rcParams.update({'font.family':'Lato','font.size':9})
m1={x['id']:x for x in json.load(open('m1.json'))}
m3={x['id']:x for x in json.load(open('m3.json'))}
a2={x['id']:x for x in json.load(open('a2.json'))['rows']}
ids=list(m1)
lab=[i[2:].lstrip('0') for i in ids]
G={'ch01','ch02','ch06','ch14'}; B={'ch36','ch37','ch38'}
col=['#257de0' if i in G else '#f47230' if i in B else '#c4c4c4' for i in ids]
panels=[('Dĺžka odseku (slová)', [m1[i]['dlzka_odseku'] for i in ids]),
        ('Kľukaté odseky: myšlienka sa otočí 3× a viac (% odsekov)', [m3[i]['klukate_odseky_pct'] for i in ids]),
        ('Dĺžka vety (slová)', [m1[i]['dlzka_vety'] for i in ids]),
        ('Dĺžka kapitoly (slová výkladu, bez rámčekov)', [m1[i]['slova'] for i in ids]),
        ('Obsadenie: rôzne mená a miesta v kapitole', [m3[i]['obsadenie'] for i in ids]),
        ('Slabé prechody medzi odsekmi (% – vektory významu)', [a2[i]['slabe_prechody'] for i in ids])]
starts={'ch01':'I','ch04':'II','ch10':'III','ch17':'IV','ch25':'V','ch30':'VI','ch32':'VII','ch38':'VIII'}
fig,axs=plt.subplots(6,1,figsize=(11,13),sharex=True)
x=range(len(ids))
for ax,(t,v) in zip(axs,panels):
    ax.bar(x,v,color=col,width=0.75)
    ax.set_title(t,loc='left',fontsize=10.5,weight='bold',color='#191919')
    for s in ('top','right'): ax.spines[s].set_visible(False)
    ax.spines['left'].set_color('#999'); ax.spines['bottom'].set_color('#999')
    ax.tick_params(colors='#555'); ax.grid(axis='y',color='#eee'); ax.set_axisbelow(True)
    for k,i in enumerate(ids):
        if i in starts:
            ax.axvline(k-0.5,color='#999',lw=0.7,ls=':')
            if ax is axs[0]: ax.text(k-0.3,max(v)*1.02,'časť '+starts[i],fontsize=8,color='#666',va='bottom')
axs[-1].set_xticks(list(x)); axs[-1].set_xticklabels(lab,fontsize=8)
axs[-1].set_xlabel('kapitola (číslovanie podľa súborov ch01 – ch42)',color='#555')
from matplotlib.patches import Patch
fig.legend(handles=[Patch(color='#257de0',label='kapitoly, ktoré sa čítajú dobre (1, 2, 6, 14)'),Patch(color='#f47230',label='kapitoly, ktoré sa čítajú ťažko (36, 37, 38)'),Patch(color='#c4c4c4',label='ostatné')],loc='upper center',ncol=3,frameon=False,bbox_to_anchor=(0.5,0.995))
fig.tight_layout(rect=(0,0,1,0.975))
fig.savefig('citatelnost.png',dpi=110)
