import sys; sys.path.insert(0,"/private/tmp/claude-501/-Users-qriemannian-Claude-projects-Orchestrator/1cbfdf96-4d96-4fe9-8752-12649b31135b/scratchpad/root-atlas-sh")
from census import *
import numpy as np, itertools, math
phi=(1+5**0.5)/2; phis=(1-5**0.5)/2
s,n=1,1
B=blocks(5,s,n)
def trw(w):
    M=np.array([[[1,0],[0,0],[0,0],[1,0]]],dtype=np.int64)
    for a in w: M=matmul(M,B[a-1:a],s,n)
    return (int(M[0,0,0]+M[0,3,0]), int(M[0,0,1]+M[0,3,1]))
v=lambda t: t[0]+t[1]*phi
vs=lambda t: t[0]+t[1]*phis
# minimal hyperbolic |trace| per k, k=1..11 (vectorized)
L=levels(B,11,s,n)
for k in range(1,12):
    t0,t1=traces_level(L,k,s,n)
    val=np.abs(t0+t1*phi)
    hyp=val>2+1e-9
    i=np.argmin(np.where(hyp,val,1e18))
    # decode word index -> sequence
    idx=i; w=[]
    for _ in range(k): w.append(idx%4+1); idx//=4
    w=w[::-1]
    print(k,'min |tr| =',round(val[i],9),' (k+1)phi=',round((k+1)*phi,9),' 3+phi=',round(3+phi,9),' argmin word',w, 'count attaining', int(np.sum(np.abs(val-val[i])<1e-9)))
def necklaces(m):
    seen=set(); out=[]
    for w in itertools.product(range(1,5),repeat=m):
        rots=[w[i:]+w[:i] for i in range(m)]
        c=min(rots)
        if c not in seen: seen.add(c); out.append(c)
    return out
def inv(w): return tuple(5-a for a in reversed(w))
def canon(w): return min(w[i:]+w[:i] for i in range(len(w)))
tot=0;hyp=0;rec=[];viol=0
for m in range(1,8):
    for w in necklaces(m):
        tot+=1
        t=trw(w)
        if abs(v(t))<=2+1e-9: continue
        hyp+=1
        if canon(inv(w))==w:
            rec.append(w)
            if not abs(vs(t))>2: viol+=1
print('necklaces m<=7:',tot,'hyperbolic',hyp,'reciprocal',len(rec),'violations of |t^sigma|>2:',viol)
print('reciprocal by m:',{m:sum(1 for w in rec if len(w)==m) for m in range(1,8)})
c3=[w for m in range(1,4) for w in necklaces(m) if abs(v(trw(w)))>2+1e-9]
print('hyperbolic classes m<=3:',len(c3),' reciprocal among them:',[w for w in c3 if canon(inv(w))==w])
for w in [(2,),(3,),(1,4),(2,3),(1,1,2),(1,3,1,4,2,4)]:
    t=trw(w); print(w,'trace',t,'=',round(v(t),6),'sigma',round(vs(t),6),'reciprocal',canon(inv(w))==canon(w))
