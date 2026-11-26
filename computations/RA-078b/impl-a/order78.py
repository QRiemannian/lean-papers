# V2: the neighbour reading — units of the order of discriminant t^2-4 (x^2-(t^2-4)y^2=-4)
from math import isqrt
def negsolv(D, ymax):
    for y in range(1, ymax):
        v=D*y*y-4
        x=isqrt(v)
        if x*x==v: return (x,y)
    return None
def recip(t):
    for a in range(0,t+1):
        r=a*(t-a)-1
        if r>0 and isqrt(r)**2==r: return True
    return False
f=[]
for t in range(3,61):
    D=t*t-4
    # norm -1 unit of the order, if it exists, has y < t (bound as in spec route with f=1) - search generously
    s=negsolv(D, 4*t)
    if recip(t)!=(s is not None): f.append(t)
print("order-reading failures:", f, len(f))
