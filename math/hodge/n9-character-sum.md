# Exact finite-field character sum for a Dickson polynomial family

**IDs:** S26-N9-FFT-001, S26-N9-FIBER-001, S26-N9-EXACT-001.  
**Status:** ordinary mathematical proof of identities; reproducible exact computation of integer values; not formal verification.  
**Date:** 2026-12-01.

## Definitions

Let $q=5^n$, $k=\mathbb F_q$, and let $\chi:k\to\{0,1,-1\}$ be the quadratic character extended by zero. Set
$$D(t)=t^7-7t^5+14t^3-7t,$$
$$H(u,x)=(x+2)u+x^3+x+1,$$
$$S_n=\sum_{t,x\in k}\chi(H(D(t),x)).$$
The number of affine solutions of $y^2=H(D(t),x)$ is $q^2+S_n$.

## Additive convolution (S26-N9-FFT-001)

Define $R(u)=\#\{t:D(t)=u\}$, $v(x)=-(x^3+x+1)/(x+2)$ for $x\ne-2$, and
$$B(v)=\sum_{x\ne-2,\ v(x)=v}\chi(x+2).$$
Since $H(u,-2)=-9=1$ in characteristic 5 and $H(u,x)=(x+2)(u-v(x))$ otherwise, multiplicativity gives
$$S_n=q+\sum_{u,v}R(u)B(v)\chi(u-v).$$
This identity covers zero character values as well.

Choose a polynomial basis identifying the additive group with $(\mathbb Z/5\mathbb Z)^n$. For a prime $p\equiv1\pmod5$ other than 5, choose a primitive fifth root $\omega\in\mathbb F_p$. Define $\widehat f(\xi)=\sum_z f(z)\omega^{\xi\cdot z}$. Orthogonality follows by multiplying the one-dimensional sums $\sum_{j=0}^4\omega^{aj}$, equal to 5 if $a=0$ and 0 otherwise. Substituting the inverse transform of $\chi$ proves
$$S_n=q+q^{-1}\sum_{\xi}\widehat R(-\xi)\widehat B(\xi)\widehat\chi(\xi)\pmod p.$$
The separable radix-5 transform requires $O(nq)$ field operations per prime and $O(q)$ storage. This is $O(q\log q)$ arithmetic operations for the transform; finite-field setup and enough CRT modulus bits must also be accounted for in an asymptotic bit-cost analysis.

## Fiber multiplicities

For $n=3,9$, $q\equiv-1\pmod7$. Every $t\in k$ is $z+z^{-1}$ with $z$ in $k^\times$ or in the norm-one subgroup of $\mathbb F_{q^2}^\times$. Indeed $z$ solves $Z^2-tZ+1=0$; Frobenius either fixes or inverts it. The identity $D(z+z^{-1})=z^7+z^{-7}$ follows by expansion.

For $u\ne\pm2$, inversion identifies exactly two distinct roots of $Z^2-uZ+1$. If these are split, the seventh power is bijective on $k^\times$ (since $7\nmid q-1$), and no norm-one preimage exists. Thus $R(u)=1$. If they are nonsplit, the seventh power on the norm-one cyclic group has kernel of size 7, and $R(u)=7$ or 0 according as the root belongs to its image or not. For $u=\pm2$, there are seven roots in the norm-one group, with one fixed under inversion and three pairs; the split root is the same fixed root. Thus $R(\pm2)=4$.

The count of split values other than $\pm2$ is $(q-3)/2$; nonsplit image values other than $\pm2$ number $((q+1)/7-2)/2$. This yields at $n=9$:

| Multiplicity | Count |
|---|---:|
| 0 | 837054 |
| 1 | 976561 |
| 4 | 2 |
| 7 | 139508 |

Image size 1116071. The image sizes over degrees 1 and 3 are 5 and 71 (over F5 the polynomial equals the identity as a function). In degree 9, membership in the image for an element of a subfield agrees with membership in that subfield's image: for degree 3 this follows from the split/nonsplit classification and the fact that the index $(5^9+1)/(5^3+1)=5^6-5^3+1$ is coprime to 7; for degree 1 every element is already in the image. Hence the Frobenius orbit count is $5+(71-5)/3+(1116071-71)/9=124027$. The split nonendpoint counts in degrees 1,3,9 are 1,61,976561. Their types are unchanged by odd-degree field extensions. Thus the number of multiplicity-one orbits in degree 9 is $1+(61-1)/3+(976561-61)/9=108521$.

Writing $A(u)=\sum_x\chi(H(u,x))$, it also follows that
$$S_9\equiv4A(2)+4A(-2)+\sum_{\chi(u^2-4)=1}A(u)\pmod7.$$
This does not evaluate the remaining sum in closed form.

## Exact computation (S26-N9-EXACT-001)

| n | q | S_n | S_n - q |
|---:|---:|---:|---:|
| 1 | 5 | 5 | 0 |
| 3 | 125 | 350 | 225 |
| 6 | 15625 | 51250 | 35625 |
| 9 | 1953125 | -12250000 | -14203125 |

The two NTT primes are 1000000021 and 1000000181. For n=9 the residues are 987750021 and 987750181. Since $|S_n|\le q^2$ and their product exceeds $2q^2$ for these runs, centered Chinese remainder reconstruction uniquely recovers the integer.

The two degree-nine field presentations use $X^9+X^4-1$ and $X^9+2X^4-2$ over F5. Both are irreducible (independently checked with SymPy). The C++ implementation builds logarithm tables and checks that the chosen element generates all nonzero encoded elements. The two NTT primes were also checked for primality. Direct enumeration is checked for n=1 and n=3; both degree-nine presentations give the same output.

Reproduce with GCC or Clang supporting C++17 and the __int128 extension (do not disable assertions):

```sh
g++ -O3 -std=c++17 n9_exact.cpp -o n9_exact
./n9_exact
```

See [source](n9_exact.cpp) and [recorded output](n9_exact_results.txt). The code was rerun before publication. A separate Claude implementation reportedly obtained the same S9 with a different transform organization and field presentation; its code has not been directly inspected here.

The interpretation $s_n=S_n-q$ as a transcendental Frobenius trace requires geometric hypotheses; see [conditional reconstruction](frobenius-polynomial.md). The integer sum itself makes no assertion about the Hodge conjecture.
