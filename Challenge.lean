/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Analysis.Asymptotics.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Data.ENat.Basic
public import Mathlib.Data.Set.Card

@[expose] public section

/-!
# Ben Green's Open Problem 82 (Littlewood's Problem on Zeros of Cosine Polynomials; Bedert 2025)

For any finite set of integers $A \subset \mathbb{Z}$ of cardinality $n$, Littlewood's problem
(recorded as Problem 82 on Ben Green's list of 100 open problems) asks how many zeros the cosine
polynomial
$$f_A(\theta) = \sum_{a \in A} \cos(2 \pi a \theta)$$
must have in $[0, 1)$.

Benjamin Bedert (`arXiv:2407.16075`, 2025) proved that every such cosine polynomial of size $n$
has at least $(\log \log n)^{1 - o(1)}$ zeros in $[0, 1)$ (in fact $\Omega(\log \log n /
\log \log \log n)$), improving upon earlier bounds of Borwein–Erdélyi–Ferguson–Lockhart (2008),
Erdélyi (2020), and Sahasrabudhe (2019).

This file states `Green82.green_82_lower_bound` verbatim in both namespace and type from
`google-deepmind/formal-conjectures` (`FormalConjectures/GreensOpenProblems/82.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- B. Bedert, *An improved lower bound for a problem of Littlewood on the zeros of cosine
  polynomials*, arXiv:2407.16075 (2025).
- B. Green, *100 open problems*, Problem 82,
  https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.82.
- O. C. McGehee, L. Pigno, and B. Smith, *Hardy's inequality and the $L^1$ norm of exponential
  sums*, Ann. of Math. (2) **113** (1981), 613–618, https://doi.org/10.2307/2007000.
- T. Juškevičius and J. Sahasrabudhe, *Cosine polynomials with few zeros*, arXiv:2005.01695 (2020).
-/

open Filter Real Set
open scoped Finset

namespace Green82

/-- Lower bound: every set has at least $(\log \log n)^{1-o(1)}$ zeros. -/
theorem green_82_lower_bound :
    ∃ o : ℕ → ℝ, o =o[atTop] (fun _ ↦ (1 : ℝ)) ∧
      ∀ᶠ n in atTop, ∀ A : Finset ℤ, A.card = n →
        (⌊(Real.log (Real.log n)) ^ (1 - |o n|)⌋₊ : ℕ∞) ≤
        ({θ : ℝ | θ ∈ Ico 0 1 ∧ ∑ a ∈ A, cos (2 * π * a * θ) = 0} : Set ℝ).ncard := by
  sorry

end Green82
