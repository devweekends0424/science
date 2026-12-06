"""Exact six-slot antisymmetrizer controls. Python standard library only."""
from collections import Counter
from fractions import Fraction
from itertools import permutations

SLOTS = tuple(range(6))
PAIRING = ((0, 1), (2, 3), (4, 5))


def sign(perm):
    return (-1) ** sum(
        perm[i] > perm[j] for i in SLOTS for j in SLOTS if i < j
    )


def components(perm):
    """Components of two overlaid perfect matchings, keeping parallel edges."""
    parent = list(SLOTS)

    def root(i):
        while parent[i] != i:
            i = parent[i]
        return i

    for a, b in PAIRING:
        parent[root(a)] = root(b)
        parent[root(perm[a])] = root(perm[b])
    return len({root(i) for i in SLOTS})


def require(condition, label):
    if not condition:
        raise SystemExit(f"FAIL: {label}")


def main():
    terms = tuple(permutations(SLOTS))
    counts = Counter((components(p), sign(p)) for p in terms)
    expected = {1: 192, 2: 144, 3: 24}
    require(len(terms) == 720, "permutation count")
    require(
        counts == {(k, s): n for k, n in expected.items() for s in (1, -1)},
        "matching count",
    )
    r = 18
    even, odd = (sum(counts[k, s] * r**k for k in expected) for s in (1, -1))
    require(even == odd == 190080, "negative control")
    # In the standard tensor basis, these 720 ordered tensors are all
    # distinct. Accumulate the antisymmetric projection, then take its norm.
    coeffs = Counter()
    for p in terms:
        coeffs[p] += sign(p)
    squared_norm = Fraction(sum(c * c for c in coeffs.values()), len(terms)**2)
    require(squared_norm == Fraction(1, 720), "positive control")
    print(f"permutations={len(terms)}; cycles 1/2/3, even=odd: {list(expected.values())}")
    print(f"r={r}; even={even}; odd={odd}; signed_sum={even - odd}")
    print(f"positive_control_squared_norm={squared_norm}")


if __name__ == "__main__":
    main()
