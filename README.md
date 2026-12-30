# LeanRHDerivation

**Research question.** Can a construction from the C19 action replace part of the arithmetic in two existing proofs and yield a smaller Lean proof of the classical Riemann hypothesis?

**Current result.** Lean verifies a comparison between the two leading divisibility rates and a limitation of the C19 construction. The Riemann hypothesis remains a target in this project. No reduction in total proof size has been established.

## What is proved here

| Lean source | Result | Scope |
| --- | --- | --- |
| [Geometry](LeanRHDerivation/Geometry.lean) | The weighted directional frame has Gram matrix 12I. Sampling the 18 directions preserves exactly the common divisors of the three coordinates and of all two-by-two minors. | Integer linear directional samples. The positive faces recover the axes. |
| [Reduction](LeanRHDerivation/Reduction.lean) | For a fixed current layer, the previous layer can give any next layer. Universal divisibility of all sampled minors of two integer readouts reduces to divisibility of the axis minors on arbitrary states. | Unrestricted initial pairs, one update, readouts of the next layer alone. |
| [Rates](LeanRHDerivation/Rates.lean) | The leading rates admit an exact difference formula, a uniform relative bound and a sufficient margin for transferring an inequality. | The same finite support and the same nonnegative weights. Actual divisibility and eligibility of primes remain separate obligations. |

Write A for the weighted sum of p/(p²−1) and B for the corresponding sum of (p−1)/p². For every finite set with p ≥ X ≥ 2, Lean proves

```text
0 ≤ A − B
(X − 1)(A − B) ≤ 2B
(X − 1)A > (X + 1)C  implies  B > C
```

Here C must include every relevant cost. This comparison applies before any claim about the full proofs. A different set of primes, different multiplicities or rounding losses can change the result. The comparison uses elementary arithmetic alone. The C19 results identify restrictions on possible constructions.

## Reproduce

Lean 4.37.0 and Mathlib are pinned. The only direct project dependency is [C19Core at 6e13055f](https://github.com/gpartin/C19Core/tree/6e13055f085dd4d867eaabdab9ec70e44fb68b7c). The original derivation was pinned to C19Core 256162ba4119650411258c4776638458ad21a481 and uses its V3.7 action, two complex triples, unit kinetic weights, χ₀ = 19, six face directions of weight 2 and twelve edge directions of weight 1. No change to the update is made.

```sh
lake exe cache get
lake build LeanRHDerivation C19Core.Stationarity
lake env lean -DwarningAsError=true Audit.lean
```

[Audit.lean](Audit.lean) prints Mathlib's target, checks the action and equation interfaces, screens transitive module names and checks the axioms of the listed results. The separate stationarity interface is checked for provenance. The dynamical reduction uses the base project's reversible update. Neither reference proof is a dependency.

See the [research plan and acceptance criteria](docs/PLAN.md) for the next calculation and the comparison protocol.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
