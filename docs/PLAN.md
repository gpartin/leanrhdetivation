# Reduction plan · v0.1.0

## Endpoint

Produce an independent Lean theorem whose type is exactly Mathlib's `RiemannHypothesis`, with no hypotheses, no extra axioms and no import of either reference proof or LeanPool. Any chosen initial family must be constructed and shown to have the required properties. A conditional implication or a finite-height check remains an intermediate result.

We will count a C19 contribution only if removing the relevant property of the action or geometry invalidates a necessary argument. Loading the definitions, padding a proof term or re-encoding an existing determinant does not meet that standard.

## Reference map

The [short Alpöge–Claude proof](https://math.mit.edu/~drew/shortgrh/) at `72fead10` and the [OpenAI proof](https://math.mit.edu/~drew/erh/) at `0a7d702ba75d` have separate verification records. [Eto, section 8, table 4](https://hexagonmath.org/pdf/2612.01637v1#page=26) explains the overlap. These are comparison sources only.

| Mathematical job | Alpöge–Claude | OpenAI | C19 research question |
| --- | --- | --- | --- |
| Produce a nonzero auxiliary object | Gram determinant of theta lifts | Tensor with arithmetic labels | Can multiple actual time layers produce a smaller integral object? |
| Supply local divisibility | Inert primes, height-two logarithm and derivatives | Dwork splitting at unramified primes in a class | Which primes qualify for the very same object, and to what power? |
| Repeat the gain while controlling costs | Multiple lifts | Frobenius and placement of labels | Can one C19 relation do more than copy coordinates? |
| Deduce the global bound | Arithmetic estimates and analytic argument | Different arithmetic estimates and analytic argument | Reconstruct the shorter compatible argument for classical RH alone. |

## Stages

1. **Compare rates and eliminate redundant directions. Verified locally.** See the three modules in the [README](../README.md). The comparison is valid on shared support. Record actual prime sets, costs and multiplicities separately before using it.
2. **Construct the arithmetic object. Open, decisive.** Start with a finite periodic C19 lattice. Fix exact rational initial data independent of the prime being tested. Write the three-layer difference `next − 2 now + old` using the actual V3.7 force. Extract its integral coefficients after charging every denominator, including the timestep. Compute the common divisors of nonzero minors with the current data, first symbolically for a full family. Compare to the identity frame and isolate the effect of the nonlinear term. A relation caused solely by clearing denominators, zero minors, the 12I normalization or repeated copies earns no gain. Prove a prime-power lower bound for one nonzero construction on an explicitly counted set of primes. If this attempt fails, stop that construction before undertaking the global proof.
3. **Transfer to one global argument. Open.** Choose one reference strategy with compatible hypotheses. Prove nonvanishing, simultaneous divisibility, amplification and the actual size bound for that same object. Show the margin survives rounding, exceptional primes, denominator costs and auxiliary choices. Apply `transfer_surplus` only where its hypotheses match. Prove the resulting analytic estimate is sufficient for all heights, including any exceptional range.
4. **Verify the endpoint and measure the reduction. Open.** Check the exact type, axiom dependencies, absence of reference imports and reproducibility from a clean checkout. Evaluate size and conceptual dependence as described below.

## How to decide whether the proof is smaller

For each proof start from the classical RH declaration alone. Count the transitive nonstandard declarations used by its type and proof, including C19Core and other project dependencies. Deduplicate shared declarations. Compare proof-term sizes and the mathematical constructions eliminated. Record Lean and Mathlib versions, build time and peak memory separately. The reference repositories also prove stronger results, so their overall line counts would exaggerate any saving. Claim a smaller proof only after both RH-only comparisons are available on comparable terms.

## Why the direct determinant shortcut stops

| Item | Finding |
| --- | --- |
| Issue | The full family of linear directional minors gives no new common prime power. |
| Why it matters | Additional divisibility must outweigh the cost of building the object. |
| Symptoms | `minors_dvd_iff` works in both directions for every integer modulus. |
| Expected symptoms | A useful new constraint would force a modulus absent from the unrestricted axis data. |
| Root cause | Positive faces recover all axes, and every other minor is an integer combination of axis minors. Also the previous layer can realize any next layer at fixed current data. |
| Corrective action | Test the three-layer relation above. Preserve the two equivalences as regression checks. This rules out only the stated shortcut. |
