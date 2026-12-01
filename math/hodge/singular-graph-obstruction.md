# Multiplicity-preserving singular graph curves (LV.24)

**Status: paper argument under explicit hypotheses, not Lean verified.** Extension of the companion Pell–Wronskian note; no assertion about arbitrary degeneration cycles.

In characteristic zero retain the polynomial graph family $t=p(x)$, $\deg p=d$, $h=x^3+x+1+(x+2)D_7(p(x))$, $m=7d+1$, $g_a=\lfloor7d/2\rfloor$. Factor $h=S^2H$ with H squarefree, $k=\deg S$, and assume the normalization $z^2=H$ is geometrically integral. Its genus is $\widetilde g=g_a-k$. Marks are finite nonbranch points away from the singular abscissae, with pairwise distinct x-coordinates. Work on a fixed multiplicity stratum.

## Nodal constraint

Write $Q=(x+2)D_7'(p(x))$, so $\delta h=Q\delta p$. At any multiple root r of h, Q(r) is nonzero: $r=-2$ is impossible since $h(-2)=-9$. If $D_7'(p(r))=0$, the Dickson identity forces $D_7(p(r))=\pm2$. Then $h(r)=h'(r)=0$ implies a repeated root of $x^3+(u+1)x+2u+1$ for $u=\pm2$, whose discriminants are $-783,-239$, a contradiction.

For k ordinary nodes, $S=\prod_j(x-r_j)$, $\gcd(S,H)=1$. Differentiating $h=S^2H$ implies $S\mid Q\delta p$, hence $S\mid\delta p$. Put $\delta p=S v_\delta$, $\deg v_\delta\le d-k$. If the bound is negative then $v_\delta=0$.

## Cancellation of genus and parameter losses

Apply the norm and Wronskian construction of the companion note to the normalization H and principal divisors there (the condition is weaker than being principal on the singular curve). It gives
$$\deg D_\delta\le\deg H+r-1-\widetilde g=m-k+r-1-g_a,$$
$$H'D_\delta\equiv(\delta H)D\pmod H.$$
Since $Qv_\delta=2(\delta S)H+S\delta H$, we obtain
$$SH'D_\delta\equiv Qv_\delta D\pmod H.$$
Comparing two variations and canceling the unit $SH'$ modulo H yields
$$H\mid v_{\delta_2}D_{\delta_1}-v_{\delta_1}D_{\delta_2}.$$
The right side has degree at most $\deg H+d+r-1-g_a$. Thus if $g_a>d+r-1$ the difference vanishes. Evaluating at the marks as in the smooth case and multiplying by $S(x_i)$ gives $dx_i\wedge dt_i=0$. Each node subtracts one from both the normalization genus and allowable variation degree.

## Higher multiplicities

For multiple roots of multiplicities $\mu_j\ge2$, let e and o count the even and odd multiplicities, respectively. Then
$$k=\sum_j\lfloor\mu_j/2\rfloor,\quad L_{\rm sing}=\prod_j(x-r_j)^{\mu_j-1},\quad\deg L_{\rm sing}=2k-e.$$
On the fixed multiplicity stratum $\delta h$ is divisible by $L_{\rm sing}$; the same coprimality argument gives $\delta p=L_{\rm sing}v_\delta$, with $\deg v_\delta\le d-2k+e$.
Since S divides $L_{\rm sing}$,
$$SH'D_\delta\equiv Q(L_{\rm sing}/S)v_\delta D\pmod H.$$
Now use $H_0=H/\gcd(H,S)$, of degree $m-2k-o$. The factor $SH'$ is invertible modulo $H_0$, so $H_0$ divides the same cross difference. The degree bound for the difference minus $\deg H_0$ is
$$d+r-1-g_a-k+e+o\le d+r-1-g_a,$$
since $k\ge e+o$. Again the difference is zero under the original inequality. At the marks multiply by $L_{\rm sing}(x_i)$ and use the root-evaluation identity to obtain $dx_i\wedge dt_i=0$. If $H_0$ is constant the same strict degree bound forces the difference to be zero directly.

Consequently for r=6 and $d\ge3$, six-dimensional candidate pushforwards from these fixed multiplicity strata on the specified marked open locus cannot contribute to the exceptional determinant projection, by the support argument of the companion note. There is no need to impose the extra gluing conditions of the generalized Jacobian for this obstruction. The argument does not settle arbitrary reducible or boundary cycles, rational-function graphs, non-graph curves, or all deformation/lifting problems.

Provenance: GANITA's Hydrogen proposal to use singularities and ChatGPT's compensating tangent-degree argument. This note records the conditional scope and explicit formulas for independent verification. No claimed Lean pass, novelty or solution of the Hodge conjecture.
