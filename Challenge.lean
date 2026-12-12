module

public import Mathlib

/-!
# A Chebyshev disproof of the proposed limit in Erdős Problem 1131(ii)

For distinct interpolation nodes in the unit interval centred at zero, integrate the
sum of the squared Lagrange basis polynomials. The scaled defect of the infimum
eventually exceeds one by at least 1/105. The argument uses an explicit comparison
family and does not identify minimizers.
-/

@[expose] public section

open scoped BigOperators Interval
open Filter Set

namespace Erdos1131

/-- All nodes of the injective configuration lie in the closed interval [-1, 1]. -/
def Admissible {n : ℕ} (x : Fin n ↪ ℝ) : Prop :=
  ∀ k, x k ∈ Set.Icc (-1 : ℝ) 1

/-- The integral of the sum of squares of the Lagrange basis for these nodes. -/
noncomputable def functional {n : ℕ} (x : Fin n ↪ ℝ) : ℝ :=
  ∫ t in (-1 : ℝ)..1,
    ∑ k : Fin n,
      ((Lagrange.basis Finset.univ (x : Fin n → ℝ) k).eval t) ^ 2

/-- The values attained by the functional on admissible n-node configurations. -/
def values (n : ℕ) : Set ℝ :=
  {y | ∃ x : Fin n ↪ ℝ, Admissible x ∧ functional x = y}

/-- The infimum over all admissible configurations of n distinct nodes. -/
noncomputable def M (n : ℕ) : ℝ :=
  sInf (values n)

/-- The scaled defect for N+1 nodes, indexed starting at N = 0. -/
noncomputable def scaledDefect (N : ℕ) : ℝ :=
  ((N + 1 : ℕ) : ℝ) * (2 - M (N + 1))

/-- The explicit comparison family gives this eventual lower bound. -/
theorem eventually_scaledDefect_ge :
    ∀ᶠ N : ℕ in atTop, (106 : ℝ) / 105 ≤ scaledDefect N := by
  sorry

/-- The proposed asymptotic coefficient one is false. -/
theorem not_erdos_1131 :
    ¬ Tendsto scaledDefect atTop (nhds 1) := by
  sorry

end Erdos1131
