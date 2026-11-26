# V2 independent check: field fundamental units, norm -1 solvability, witnesses
from math import isqrt
def sqf(n):
    f=1; d=1; m=n; p=2
    while p*p<=m:
        e=0
        while m%p==0: m//=p; e+=1
        f*=p**(e//2); d*=p**(e%2); p+=1
    d*=m
    return f,d
def fund(d):
    # least (x,y), y>0, x>0 with x^2-d y^2 = +-4 (unit (x+y sqrt d)/2 > 1 of max order)
    y=1
    while True:
        for s in (-4,4):
            v=d*y*y+s
            if v>0:
                x=isqrt(v)
                if x*x==v: return x,y,s
        y+=1
def recip(t):
    # symmetric witness (7.12): (2a-t)^2+(2b)^2 = t^2-4, b != 0
    for a in range(-t*t, t*t):
        r=a*(t-a)-1
        if r>0:
            b=isqrt(r)
            if b*b==r: return (a,b,b,t-a)
    return None
fails=[]
for t in range(3,61):
    f,d=sqf(t*t-4); x,y,s=fund(d); R=recip(t) is not None
    if R != (s==-4): fails.append((t,d,R,s))
print("fails(field reading):",fails)
for t in (15,39,43):
    f,d=sqf(t*t-4); print(t, t*t-4, "f,d=",(f,d),"fund=",fund(d),"d%8=",d%8,"witness",recip(t))
