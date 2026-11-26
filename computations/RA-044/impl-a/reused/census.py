import numpy as np, sys, math
# ring Z[x]/(x^2 - s x - n); matrices as int64 arrays (...,4,2) entries order 00,01,10,11
def rmul(a0,a1,b0,b1,s,n):
    return a0*b0 + n*a1*b1, a0*b1 + a1*b0 + s*a1*b1
def matmul(A,B,s,n):
    # A,B shape (N,4,2) elementwise-paired
    out=np.empty_like(A)
    for (i,j) in ((0,0),(0,1),(1,0),(1,1)):
        acc0=0;acc1=0
        for k in (0,1):
            x0,x1=rmul(A[:,2*i+k,0],A[:,2*i+k,1],B[:,2*k+j,0],B[:,2*k+j,1],s,n)
            acc0=acc0+x0;acc1=acc1+x1
        out[:,2*i+j,0]=acc0; out[:,2*i+j,1]=acc1
    return out
def blocks(q,s,n):
    # S, T with lambda = x ; R = TS
    def m(a,b,c,d): return np.array([[a,b,c,d]],dtype=np.int64).reshape(1,4,2)
    S=np.array([[[0,0],[-1,0],[1,0],[0,0]]],dtype=np.int64)
    T=np.array([[[1,0],[0,1],[0,0],[1,0]]],dtype=np.int64)
    R=matmul(T,S,s,n)
    out=[]; P=np.array([[[1,0],[0,0],[0,0],[1,0]]],dtype=np.int64)
    for a in range(1,q):
        P=matmul(P,R,s,n); out.append(matmul(P,S,s,n)[0])
    return np.array(out)
def levels(B,K,s,n):
    L=[None, B.copy()]
    m=len(B)
    for k in range(2,K+1):
        prev=L[-1]
        A=np.repeat(prev,m,axis=0); C=np.tile(B,(len(prev),1,1))
        L.append(matmul(A,C,s,n))
    return L
def traces_level(L,k,s,n,split=None):
    if split is None or k<=split:
        X=L[k]; return X[:,0,0]+X[:,3,0], X[:,0,1]+X[:,3,1]
    a=split; b=k-split
    A=L[a]; Bm=L[b]
    res0=[];res1=[]
    CH=256
    for st in range(0,len(A),CH):
        Ac=A[st:st+CH]
        t0=np.zeros((len(Ac),len(Bm)),dtype=np.int64); t1=np.zeros_like(t0)
        for (i,j) in ((0,0),(0,1),(1,0),(1,1)):
            # tr(AB)=sum_{i,j} A_ij B_ji
            a0=Ac[:,2*i+j,0][:,None]; a1=Ac[:,2*i+j,1][:,None]
            b0=Bm[:,2*j+i,0][None,:]; b1=Bm[:,2*j+i,1][None,:]
            x0,x1=rmul(a0,a1,b0,b1,s,n)
            t0+=x0; t1+=x1
        res0.append(t0.ravel()); res1.append(t1.ravel())
    return np.concatenate(res0), np.concatenate(res1)
