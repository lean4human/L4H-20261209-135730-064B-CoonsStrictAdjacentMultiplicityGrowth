import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.EReal.Basic

open scoped BigOperators

/-- The value of a finitely supported multiplicity function in radix `ell`. -/
noncomputable def CoonsAdjacentGrowth.weight (ell : ℕ) (a : ℕ →₀ ℕ) : ℕ :=
  a.sum (fun i d => d * ell ^ i)

/-- Partitions with at most `k` copies of each power of `ell`. -/
def CoonsAdjacentGrowth.Partitions (k ell n : ℕ) :=
  {a : ℕ →₀ ℕ // (∀ i, a i ≤ k) ∧ CoonsAdjacentGrowth.weight ell a = n}

noncomputable def CoonsAdjacentGrowth.count (k ell n : ℕ) : ℕ :=
  Nat.card (CoonsAdjacentGrowth.Partitions k ell n)

noncomputable def CoonsAdjacentGrowth.readout (k ell n : ℕ) : ℝ :=
  Real.log (CoonsAdjacentGrowth.count k ell n) / Real.log n

/-- The limsup of the log ratio along all natural inputs tending to infinity. -/
noncomputable def CoonsAdjacentGrowth.exponent (k ell : ℕ) : EReal :=
  ⨅ (N : ℕ) (_ : 2 ≤ N), ⨆ (n : ℕ) (_ : N ≤ n), (CoonsAdjacentGrowth.readout k ell n : EReal)

/-- Michael Coons's strict comparison of adjacent limsup exponents in §3. -/
def wishpool_target_prop : Prop :=
  ∀ ell : ℕ, 2 ≤ ell → ∀ k : ℕ, ell - 1 ≤ k →
    CoonsAdjacentGrowth.exponent k ell < CoonsAdjacentGrowth.exponent (k + 1) ell
