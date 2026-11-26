import math, cmath
phi=(1+5**0.5)/2
R=math.sqrt(phi)
def mob(M,z):
    a,b,c,d=M; return (a*z+b)/(c*z+d)
def mul(A,B):
    a,b,c,d=A; e,f,g,h=B
    return (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)
S=(0,-1,1,0); T=(1,phi,0,1); Ti=(1,-phi,0,1)
gens=[S,T,Ti]
def dist(z): return math.asinh(abs(abs(z)**2-R*R)/(2*R*z.imag))
z5=cmath.exp(1j*math.pi/5)  # fixed by TS
zi=1j
# BFS over reduced words up to length L; dedupe by rounded image of a generic point
L=22
seen=set(); frontier=[((1,0,0,1),None)]
best5=(9,None); best2=(9,None)
key=lambda M: (round(mob(M,0.31+1.7j).real,9), round(mob(M,0.31+1.7j).imag,9))
seen.add(key((1,0,0,1)))
count=0
for depth in range(L):
    new=[]
    for M,last in frontier:
        for gi,g in enumerate(gens):
            N=mul(M,g)
            k=key(N)
            if k in seen: continue
            seen.add(k); new.append((N,gi)); count+=1
            for z,lab in ((z5,5),(zi,2)):
                w=mob(N,z)
                if w.imag<1e-9: continue
                dd=dist(w)
                if lab==5 and dd<best5[0]: best5=(dd,w,depth+1)
                if lab==2 and dd<best2[0]: best2=(dd,w,depth+1)
    # prune: keep elements whose image of i has Im > 1e-3 (deep cusp words irrelevant)
    frontier=[x for x in new if mob(x[0],1j).imag>1e-4]
    if len(frontier)>400000: frontier=frontier[:400000]
print('elements',count)
print('min to order-5 orbit',best5)
print('min to order-2 orbit',best2)
print('half ln phi',math.log(phi)/2)
