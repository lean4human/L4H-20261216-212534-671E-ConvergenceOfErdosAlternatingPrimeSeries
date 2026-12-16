import Mathlib

open Filter Topology
open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∃ L : ℝ, Tendsto
    (fun N : ℕ => ∑ k ∈ Finset.range N,
      (-1 : ℝ) ^ (k + 1) * ((k + 1 : ℕ) : ℝ) / (Nat.nth Nat.Prime k : ℝ))
    atTop (𝓝 L)
