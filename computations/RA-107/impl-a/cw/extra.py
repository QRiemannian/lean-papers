import sys; sys.path.insert(0,"/private/tmp/claude-501/-Users-qriemannian-Claude-projects-Orchestrator/1cbfdf96-4d96-4fe9-8752-12649b31135b/scratchpad/root-atlas-sh")
from census import *
from run_census import run
import numpy as np, math
from math import gcd
phi=(1+5**0.5)/2
# CA-14: records at depth <=10, <=11
s,n=1,1
B=blocks(5,s,n); L=levels(B,6,s,n)
pairs=set()
for K in range(1,13):
    t0,t1=traces_level(L,K,s,n,split=6 if K>6 else None)
    m=t1!=0
    fr=np.abs(t1*0.6180339887498949-np.round(t1*0.6180339887498949))
    fr=np.where(m,fr,9)
    i=np.argmin(fr)
    pairs.add((int(t0[i]),int(t1[i]),float(fr[i]),K))
    best=min(pairs,key=lambda x:x[2])
    if K>=9: print('depth<=%d record:'%K, best[0],'+',best[1],'phi  dist %.4g (first at depth %d)'%(best[2],best[3]))
# Theta(G(6)) check: integer traces from census k<=7 + elliptic
t0,t1,signed,ukey=run(6,0,3,7,math.sqrt(3),label='G6')
ints=sorted(set(abs(int(a)) for a,b in zip(t0,t1) if b==0))
print('G6 integer |traces| (words k<=7):',ints[:40])
print(' any divisible by 3?',[x for x in ints if x%3==0])
print(' integers <=40 not div by 3 missing:',[x for x in range(1,41) if x%3 and x not in ints and x!=1])
sq=sorted(set(abs(int(b)) for a,b in zip(t0,t1) if a==0))
print('G6 sqrt3-multiples |k| present:',sq[:30])
print('mixed traces present?', any(a!=0 and b!=0 for a,b in zip(t0,t1)))
