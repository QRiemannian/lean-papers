from mpmath import mp, mpf, sqrt, acosh, asinh, cosh, sinh, log, pi, sin, cos, findroot, exp, mpc, fabs
mp.dps = 40
phi = (1+sqrt(5))/2
def dpp(z,w):  # point-point hyperbolic distance, upper half plane
    return acosh(1 + abs(z-w)**2/(2*z.imag*w.imag))
def d_brute(z,R):  # min over the semicircle |w|=R by golden-section/scan then refine
    from mpmath import mpf
    best=None
    N=4000
    for k in range(1,N):
        th = pi*k/N
        w = R*mpc(cos(th),sin(th))
        d = dpp(z,w)
        if best is None or d<best[0]: best=(d,th)
    # refine
    f=lambda th: dpp(z,R*mpc(cos(th),sin(th)))
    a,b = best[1]-pi/N, best[1]+pi/N
    g=(sqrt(5)-1)/2
    for _ in range(200):
        c=b-g*(b-a); d=a+g*(b-a)
        if f(c)<f(d): b=d
        else: a=c
    return f((a+b)/2)
def d_paper(z,R): return acosh((abs(z)**2+R**2)/(2*R*z.imag))
def d_sinh(z,R): return asinh(fabs(abs(z)**2-R**2)/(2*R*z.imag))
R=sqrt(phi)
tests=[mpc(0,1), mpc(cos(pi/5),sin(pi/5)), mpc(0.3,0.7), mpc(2,0.5), mpc(-1.1,2.3), mpc(-cos(pi/5),sin(pi/5))]
for z in tests:
    print(z, 'brute',mp.nstr(d_brute(z,R),20),'paper(5.39)',mp.nstr(d_paper(z,R),20),'sinh-form',mp.nstr(d_sinh(z,R),20))
print('half ln phi', mp.nstr(log(phi)/2,25))
z0=mpc(cos(pi/5),sin(pi/5))
print('(11.10) cosh value', mp.nstr((1+phi)/(2*sqrt(phi)*sin(pi/5)),25), 'acosh', mp.nstr(acosh((1+phi)/(2*sqrt(phi)*sin(pi/5))),25))
print('true d(z0,axis)', mp.nstr(d_sinh(z0,R),25), ' closed: asinh(1/(2 phi^{3/2} sin(pi/5)))=', mp.nstr(asinh(1/(2*phi**1.5*sin(pi/5))),25))
