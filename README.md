# Ben Green's Open Problem 82 (Littlewood's Problem on Zeros of Cosine Polynomials) in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642427.svg)](https://doi.org/10.5281/zenodo.24642427)

A complete, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of Benjamin Bedert's lower bound (`arXiv:2407.16075`, 2025) for Ben Green's Open Problem 82 (Littlewood's problem on the zeros of cosine polynomials):

> **Theorem (`Green82.green_82_lower_bound`).**
> There exists $o : \mathbb{N} \to \mathbb{R}$ with $o(n) = o(1)$ such that for all sufficiently large $n$ and every finite set $A \subset \mathbb{Z}$ of cardinality $n$,
> $$\left|\left\{\theta \in [0, 1) : \sum_{a \in A} \cos(2 \pi a \theta) = 0\right\}\right| \ge \left\lfloor (\log \log n)^{1 - |o(n)|} \right\rfloor.$$

## Exact Upstream Correspondence

`Challenge.lean` reproduces `Green82.green_82_lower_bound` verbatim in namespace and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/GreensOpenProblems/82.lean).

## Proof Architecture (`GreenOpenProblem82/Proof.lean`, 3,828 lines)

1. **Signed-Frequency Folding:** Groups signed integer frequencies $a \in A \subset \mathbb{Z}$ by $|a|$ into $\{0, 1, 2\}$-weighted natural-frequency cosine polynomials preserving the value at $\theta = 0$ and all zeros on $[0, 1)$.
2. **Self-Contained McGehee–Pigno–Smith Weighted $L^1$ Inequality (`littlewood_l1`):** Proves the weighted exponential-sum $L^1$ lower bound on the unit circle from scratch via an explicitly bounded test function on growing frequency blocks.
3. **Sparse-Product & Rational-Recurrence Structure (`sparseProductEstimate_of_littlewood`):** Constructs a perturbed companion polynomial; small product coefficients enforce an exact rational recurrence whose torsion roots share a factorial period, forcing bounded integer second differences to vanish on long interior blocks.
4. **Structured-Polynomial Root Bound (`structuredRootEstimate_of_littlewood`) & Asymptotic Inversion (`solution_of_estimates`):** Pairs squared geometric sums with direct primitive estimates on constant-coefficient blocks to deduce the $(\log \log n)^{1 - |o(n)|}$ zero lower bound.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **OMA submission:** [`lefttosolve2/open-math-agents#38629`](https://github.com/lefttosolve2/open-math-agents/pull/38629) (commit `35fb54dc4`)
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- B. Bedert, *An improved lower bound for a problem of Littlewood on the zeros of cosine polynomials*, arXiv:2407.16075 (2025).
- O. C. McGehee, L. Pigno, and B. Smith, *Hardy's inequality and the $L^1$ norm of exponential sums*, Ann. of Math. (2) **113** (1981), 613–618, https://doi.org/10.2307/2007000.
- B. Green, *100 open problems*, Problem 82, https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.82.
- T. Juškevičius and J. Sahasrabudhe, *Cosine polynomials with few zeros*, arXiv:2005.01695 (2020).

## License

Apache-2.0 (see `LICENSE`).
