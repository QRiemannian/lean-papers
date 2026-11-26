import sys; sys.path.insert(0,"/private/tmp/claude-501/-Users-qriemannian-Claude-projects-Orchestrator/1cbfdf96-4d96-4fe9-8752-12649b31135b/scratchpad/root-atlas-sh")
from census import *
import numpy as np, math
def run(q,s,n,K,xval,split=None,label=''):
    B=blocks(q,s,n)
    Lmax = K if split is None else max(split, K-split)
    L=levels(B,Lmax,s,n)
    allk=[]
    per={}
    for k in range(1,K+1):
        t0,t1=traces_level(L,k,s,n,split)
        allk.append((t0,t1))
        per[k]=len(t0)
    t0=np.concatenate([a for a,b in allk]); t1=np.concatenate([b for a,b in allk])
    print(label,'q=%d K=%d words=%d maxabs=%d,%d'%(q,K,len(t0),np.abs(t0).max(),np.abs(t1).max()))
    key=t0.astype(np.int64)*(1<<32)+t1
    signed=np.unique(key)
    print('  distinct signed traces:',len(signed))
    val=t0+t1*xval
    sg=np.where(val<0,-1,1)
    u0=t0*sg; u1=t1*sg
    ukey=np.unique(u0.astype(np.int64)*(1<<32)+u1)
    print('  distinct up to sign:',len(ukey))
    return t0,t1,signed,ukey
if __name__=='__main__':
    phi=(1+5**0.5)/2
    run(4,0,2,8,math.sqrt(2),label='G4')
    run(6,0,3,7,math.sqrt(3),label='G6')
    run(5,1,1,9,phi,label='G5')
