from pathlib import Path
import json
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy.signal import firwin, freqz

ROOT = Path(__file__).resolve().parent
OUT = ROOT / 'assets'
OUT.mkdir(exist_ok=True)
plt.rcParams.update({'font.family': 'Times New Roman', 'font.size': 13,
                     'svg.fonttype': 'none', 'axes.spines.top': False,
                     'axes.spines.right': False})

fs = 10000
t = np.arange(31) / fs
fig, axes = plt.subplots(1, 2, figsize=(16.5/2.54, 5.3/2.54), layout='constrained')
axes[0].step(t*1000, np.sin(2*np.pi*1000*t)**2, where='post', color='#0B4DBB')
axes[0].set(xlabel='Time (ms)', ylabel='Value', ylim=(-0.05, 1.05))
axes[0].grid(alpha=.25)
axes[1].stem([0, 2], [.5, .5], basefmt='k-', linefmt='C0-', markerfmt='C0o')
axes[1].set(xlabel='Frequency (kHz)', ylabel='Amplitude', xlim=(-.15, 5), ylim=(0, .65))
axes[1].grid(alpha=.25)
fig.savefig(OUT/'product.svg'); plt.close(fig)

rows=[]
fig, ax=plt.subplots(figsize=(16.5/2.54,9/2.54),layout='constrained')
for n in [10,15,20,30]:
    b=firwin(n+1,1500,fs=30000,window='hamming',scale=True)
    f,h=freqz(b,worN=8192,fs=30000)
    ax.plot(f/1000,20*np.log10(np.maximum(np.abs(h),1e-12)),label=f'FIR {n}')
    _,hf=freqz(b,worN=np.array([1000,1500,3000]),fs=30000)
    rows.append({'order':n,'coefficients':b.tolist(),'frequencies':[1000,1500,3000],
                 'gain':np.abs(hf).tolist(),'db':(20*np.log10(np.abs(hf))).tolist()})
ax.set(xlabel='Frequency (kHz)',ylabel='Magnitude (dB)',xlim=(0,8),ylim=(-65,3))
ax.grid(alpha=.25);ax.legend(ncol=2)
fig.savefig(OUT/'filter_comparison.svg');plt.close(fig)
(OUT/'filter_values.json').write_text(json.dumps(rows,indent=2),encoding='utf-8')
assert abs(sum(rows[0]['coefficients'])-1)<1e-12
assert rows[0]['gain'][0] > rows[0]['gain'][2]
print('Đã tạo hai đồ thị đối chiếu và bảng số liệu FIR.')
