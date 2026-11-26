from math import isqrt
def sq(n): return n>=0 and isqrt(n)**2==n
def threads(t):
    N=t*t-4
    for b in range(1,isqrt(N)//2+1):
        r=N-4*b*b
        if r>=0 and sq(r): return True
    return False
T=[t for t in range(3,201) if threads(t)]
A=[t for t in T if sq(t-2)]; Bf=[t for t in T if sq(t+2)]; C=[t for t in T if not sq(t-2) and not sq(t+2)]
print(len(T),len(A),len(Bf),len(C)); print('A',A); print('B',Bf); print('C',C)
print('3..40:',[t for t in T if t<=40])
# fundamental unit of Q(sqrt(t^2-4)) norm, vs threading, t<=60
def kernel(m):
    x=m;d=2
    while d*d<=x:
        while x%(d*d)==0: x//=d*d
        d+=1
    return x
def fund_unit_norm(d):
    D = d if d%4==1 else 4*d
    v=1
    while True:
        for s in (-4,4):
            u2=D*v*v+s
            if u2>0 and sq(u2): return -1 if s==-4 else 1
        v+=1
mism=[t for t in range(3,61) if threads(t)!=(fund_unit_norm(kernel(t*t-4))==-1)]
print('reciprocal but field unit norm +1 (or converse), t<=60:',mism)
# which kinds
for t in mism: print(t, 'threads',threads(t),'N(eps_field)',fund_unit_norm(kernel(t*t-4)), 'kernel',kernel(t*t-4))
# Theorem 3.3 family vs t-2 square: which u give non-fundamental units
print('u with t=u^2+2<=200 where (u+v sqrtD)/2 is not the fundamental unit:')
for u in range(1,15):
    m=u*u+4; d=kernel(m); D= d if d%4==1 else 4*d
    v=isqrt(m//D) if (m%D==0 and sq(m//D)) else None
    # fundamental unit of D
    vv=1
    while True:
        if sq(D*vv*vv-4): uu=isqrt(D*vv*vv-4); break
        if sq(D*vv*vv+4): uu=None; break
        vv+=1
    print(' u=%d t=%d D=%d (u,v)=(%d,%s) fundamental (u,v)=(%s,%d)'%(u,u*u+2,D,u,v,uu,vv))
