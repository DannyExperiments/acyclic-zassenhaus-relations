from itertools import product

def check(p,m,a,b,c):
    d = c*(a**b-a)
    assert d%m == 0 and d%(m*p) != 0
    # U is cyclic of order m. V and W are commuting order-p
    # generators acting on U on the right by a and c.
    assert pow(a,p,m) == pow(c,p,m) == 1
    ia,ic = pow(a,-1,m),pow(c,-1,m)
    def mul(x,y):
        i,j,k=x
        l,h,g=y
        return ((i+pow(ia,j,m)*pow(ic,k,m)*l)%m,(j+h)%p,(k+g)%p)
    e=(0,0,0); u=(1,0,0); v=(0,1,0); w=(0,0,1)
    def pw(x,n):
        out=e
        for _ in range(n): out=mul(out,x)
        return out
    assert mul(u,v)==mul(v,pw(u,a))
    assert mul(v,w)==mul(w,pw(v,b))
    assert mul(u,w)==mul(w,pw(u,c))
    assert pw(u,m)==e and all(pw(u,i)!=e for i in range(1,m))
    elts=list(product(range(m),range(p),range(p)))
    cases=0
    for x,y,z in product(elts,repeat=3):
        assert mul(mul(x,y),z)==mul(x,mul(y,z))
        cases+=1
    return cases

print("Verified power relations and all associativity triples:",check(2,8,5,3,5)+check(3,9,4,4,4))
