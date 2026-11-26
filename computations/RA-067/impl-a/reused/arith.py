from math import isqrt, gcd, sqrt
def sqfree(m):
    d=2
    while d*d<=m:
        if m%(d*d)==0: return False
        d+=1
    return True
def kernel(m):
    x=m;d=2
    while d*d<=x:
        while x%(d*d)==0: x//=d*d
        d+=1
    return x
def is_fund(D):
    if D%4==1: return sqfree(D)
    if D%4==0:
        m=D//4; return m%4 in (2,3) and sqfree(m)
    return False
def fund_unit(D):
    # smallest (u,v)>0 with u^2 - D v^2 = ±4
    v=1
    while True:
        for s in (-4,4):
            u2=D*v*v+s
            if u2>0 and isqrt(u2)**2==u2:
                return isqrt(u2),v,(-1 if s==-4 else 1)
        v+=1
pop=[]
for D in range(5,205):
    if is_fund(D):
        u,v,N=fund_unit(D)
        if N==-1: pop.append((D,u,v))
print('fundamental D in [5,204] with N(eps)=-1:',len(pop))
print([d for d,_,_ in pop])
print('D=73:',[x for x in pop if x[0]==73])
# norm +1 fundamental discriminants, first eight
plus=[D for D in range(5,205) if is_fund(D) and fund_unit(D)[2]==1][:10]
print('first N=+1 fundamental D:',plus)
def tmin(p, upto):
    # least t>=3 with a^2 - t a + 1 ≡ 0 mod p solvable (trace of Gamma0(p))
    for t in range(3,upto+1):
        for a in range(p):
            if (a*a-t*a+1)%p==0: return t
    return None
def n0(p):
    k=1
    while k*k*p<=4: k+=1
    return k
pos=[]
for D,u,v in pop:
    t=u*u+2; p=kernel(D); n=isqrt((t+2)//p)
    assert n*n*p==t+2
    lim=int(n0(p)*sqrt(p))
    tm=tmin(p,lim)  # None means no trace <= lim
    sys_ok = (n==n0(p)) and (tm is None or tm> n0(p)*sqrt(p))
    if sys_ok: pos.append(D)
print('floor element is systole at D =',pos)
rung=[D for D,u,v in pop if isqrt((u*u+4)//kernel(D))==n0(kernel(D))]
print('rung-geometry admits:',rung)
# 25 levels
lev=[]
for p in range(2,20001):
    if not sqfree(p): continue
    m=n0(p); lim=m*sqrt(p)
    # need no trace t in [3, floor(lim)]
    ok=True
    for t in range(3,int(lim)+1):
        # solvable mod p? check via CRT per prime factor: a^2 - t a + 1 ≡ 0 mod each prime
        x=p; d=2; good=True
        fac=[]
        while d*d<=x:
            if x%d==0: fac.append(d); x//=d
            d+=1
        if x>1: fac.append(x)
        for l in fac:
            if l==2:
                sol = any((a*a-t*a+1)%2==0 for a in range(2))
            else:
                r=(t*t-4)%l
                sol = r==0 or pow(r,(l-1)//2,l)==1
            if not sol: good=False;break
        if good: ok=False;break
    if ok: lev.append(p)
print('levels p<=20000 where rung n0 is systole:',len(lev),lev)
