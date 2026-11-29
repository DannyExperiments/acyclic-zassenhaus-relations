# Q3614 / #110 — mathematical referee report

**Disposition.** Pass. High confidence in both counterexamples and in the contradiction to the graded conclusion of Theorem 9.1 read as stated.

```text
u -- a --> v -- b --> w
 \--------- c ------>/
transport u^v by w: direct conjugation gives u^(ac)
                    conjugating both entries gives u^(c a^b)
```

For the source's right-conjugation convention, the relation (u^v)^w=(u^w)^(v^w) holds identically. Iterating conjugation by v multiplies the exponent by a each time. The group therefore satisfies u^[c(a^b−a)]=1. The exponents are 5(125−5)=600 and 4(256−4)=1008, with 2- and 3-parts 8 and 9. A torsion element in a pro-p group has p-power order, so these imply the claimed vanishing powers. The source permits all three arrows with these labels. Topological ordering u,v,w excludes an oriented cycle. A finite quotient witnessing that the actual order reaches 8 or 9 is optional for refuting the graded presentation.

The degree-two source relations are exactly the stated ones, since cubes and fourth powers land in filtration degree at least three, and the square contributes as written in characteristic two. Degree-one generation follows from the Jennings–Lazard dimension-subgroup formula, giving a surjection from the proposed restricted Lie algebra to the actual one. Its formal iterated power of u survives in the one-generator abelian restricted chain quotient obtained by killing v and w. The group power kills this element in the target, and finite graded dimensions make this rule out an arbitrary graded isomorphism. The dimension comparison is essential and is supplied.

At p=3 the literal Theorem 9.1 has the same complete-graph graded model. The underlying two-vertex pro-3 group has an infinite-order u, witnessed by the semidirect product of two copies of the additive group of 3-adic integers using the continuous power action with multiplier 4 (choose inverse multiplier for left conjugation). The proposed w-automorphism on that group would force the already-computed torsion relation, so the presumed decomposition (9.3) is unavailable. The source introduces it for special graphs and this triangle is not special. The finding concerns the graded assertion as printed and does not require any claim about the cohomology assertion independently. [Leoni–Martínez-Pérez–Weigel, §9](https://arxiv.org/html/2606.27528v1#S9)
