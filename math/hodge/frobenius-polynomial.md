# Conditional reconstruction of the Frobenius polynomial

**IDs:** S26-FROB-K-003, S26-FROB-005.  
**Status:** conditional geometric interpretation; exact algebraic checks.

Assume a smooth proper K3 model of the specified affine surface, a suitable good reduction over F5, an 18-dimensional Frobenius-stable transcendental complement, and the trace identification $s_n=S_n-5^n$. Assume $s_n=0$ for $n=1,2,4,5,7,8$, the reciprocal characteristic polynomial has positive sign, and Frobenius has characteristic polynomial $P(X)=g(X^3)$. These geometric/trace assumptions are not established by the NTT code.

Newton's identities give $9e_9=s_9-3375000$, where $e_9$ is the ninth elementary symmetric coefficient (the coefficient of $X^9$ is $-e_9$). Using the exact character sum,
$$s_9=-14203125,\qquad e_9=-1953125=-5^9.$$
The reconstructed polynomial is
$$g(Y)=Y^6-75Y^5-3125Y^4+1953125Y^3-48828125Y^2-18310546875Y+3814697265625.$$
Its normalized polynomial $G(Z)=125^{-6}g(125Z)$ is
$$G(Z)=Z^6-\tfrac35 Z^5-\tfrac15 Z^4+Z^3-\tfrac15 Z^2-\tfrac35 Z+1.$$

## Irreducibility and exclusion of roots of unity

Reduction of $g$ modulo 17 is
$$\bar g=Y^6-7Y^5+3Y^4-5Y^3+6Y^2+6Y+8.$$
The Rabin criterion is $Y^{17^6}-Y=0$ modulo $\bar g$ and gcd equal to 1 for $Y^{17^2}-Y$ and $Y^{17^3}-Y$ with $\bar g$. Irreducibility was checked using SymPy. Reproduce:
```python
import sympy as s
Y = s.symbols("Y")
g = Y**6-75*Y**5-3125*Y**4+1953125*Y**3-48828125*Y**2-18310546875*Y+3814697265625
assert s.Poly(g, Y, modulus=17).is_irreducible
```
Because $g$ is monic integral, irreducibility mod 17 implies irreducibility over Q. Scaling preserves irreducibility of $G$. If a root of $G$ were a root of unity, its monic minimal polynomial would be an integral cyclotomic polynomial; this contradicts the coefficient $-3/5$. Therefore $G$ has no root of unity. This is an ordinary argument from the exact irreducibility check, not a Lean proof.

Writing $U=Z+Z^{-1}$ yields $5U^3-3U^2-16U+11=0$. The cubic has one root in each of $(-2,-1),(-1,1),(1,2)$ by sign changes; its discriminant is 51257. This is a property of the polynomial, not by itself a determination of the characteristic-zero Hodge endomorphism field.

The arithmetic invariant
$$D=(781250-e_9)(5468750+e_9)=9613037109375=7\cdot1171875^2$$
is an exact integer identity. Its interpretation as a determinant or Pfaffian requires a separately verified cohomological model.

No conclusion that the Hodge conjecture is proved follows from this polynomial alone.
