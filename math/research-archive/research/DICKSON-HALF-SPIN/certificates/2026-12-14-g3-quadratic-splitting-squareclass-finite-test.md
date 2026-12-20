# Finite square-class test for the residual quadratic factor

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `SQUARECLASS_OBLIGATION_REDUCED / RESIDUAL_CUBIC_UNFACTORED`  
**Scope:** only the residual cubic in the forced-section Padé norm and the explicit test pair `(0,1,2,3,4,5)`; no frozen-carrier binding.

## Fields and cover

Put `F0=C(a,b)`. For the test pair, let

```
f+(a)=a(a-1)(a-2)(a-3)(a-4)^5(a-5)^5,
f-(b)=b^13(b-1)^13(b-2)^13(b-3)^9(b-4)^3(b-5)^5,
K=F0(C+ x C-),
```

where `C+` and `C-` are the normalizations of `y+^14=f+(a)` and `y-^14=f-(b)`. The two independent cyclic covers give `Gal(K/F0)=C14 x C14`, as recorded in `2026-12-14-g3-cyclic14-test-pair.md` and `2026-12-14-g3-residual-cubic-abelian-basechange-gate.md`.

## Exact kernel of square-class base change

The kernel of

```
F0*/F0*²  -->  K*/K*²
```

is exactly

```
{ [1], [f+], [f-], [f+ f-] }.
```

Proof: each cyclic degree-14 factor has exactly one quadratic subfield. It is generated respectively by `y+^7` and `y-^7`, whose squares are `f+` and `f-`. Since `Gal(K/F0)=C14 x C14`, its quotient by doubles is `C2 x C2`, so its three nontrivial homomorphisms to `C2` give exactly three quadratic subfields of `K`. For any `d in F0*`, if `d` is already a square its class is `[1]`; otherwise `d` becomes a square in `K` exactly when `F0(sqrt(d))` is one of those three quadratic subfields. This proves both inclusions.

Equivalently, square-free representatives of the two nontrivial generators are

```
[a(a-1)(a-2)(a-3)(a-4)(a-5)],
[b(b-1)(b-2)(b-3)(b-4)(b-5)],
```

because all six displayed exponents in each original polynomial are odd.

## Consequence for a linear-times-quadratic cubic

Suppose the residual monic cubic factors over `F0` as

```
G3(z)=(z-r) q2(z),
```

with `q2` monic, irreducible and separable of degree two. Then

```
G3 splits over K  <=>  [disc(q2)] is one of [1], [f+], [f-], [f+ f-].
```

The equivalence follows because an irreducible quadratic splits over `K` precisely when its discriminant becomes a square there, followed by the kernel computation above. Also `disc(G3)=disc(q2) q2(r)^2`, so `[disc(G3)]=[disc(q2)]` in `F0*/F0*²`. Thus only the discriminant square class of the actual residual cubic needs to be compared with these four classes in this factorization case.

This is a finite exact criterion, not an evaluation of the unknown discriminant. It does not determine whether `G3` is squarefree or factors as linear times irreducible quadratic. If that pattern occurs and the class matches one of the four, the resulting two `K`-rational roots still require separate dominance and component-trace checks; the criterion alone gives no nonzero correspondence.

## Gate status

- Kernel of square-class base change for the specified test cover: `PROVED`.
- Residual cubic squarefreeness/factorization over `F0`: `UNKNOWN`.
- Residual cubic discriminant class: `UNKNOWN`.
- Component dominance and mixed action: `OPEN`.
- Fixed-carrier binding and G3/G4 positive witnesses: `UNKNOWN` / `OPEN`, unchanged.
- internal workspace review: `FAILED_UNCONFIRMED`; persistent Goal allowance already consumed, no retry.

No CAS, Lean, broad factor search, Goal mutation, or heavy computation was run. The fixed target and other lanes are unchanged. This certificate narrows one test-pair obligation only and is not a general impossibility or Hodge-conjecture result.
