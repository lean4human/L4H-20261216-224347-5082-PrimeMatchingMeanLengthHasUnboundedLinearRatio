import Mathlib

def wishpool_target_prop : Prop :=
  let hasMatching : ℕ → ℕ → ℕ → Prop := fun n m len =>
    ∃ a : Fin (Nat.primeCounting n) → ℕ,
      Function.Injective a ∧
        ∀ i, m < a i ∧ a i ≤ m + len ∧ Nat.nth Nat.Prime i.val ∣ a i
  let minLength : ℕ → ℕ → ℕ := fun n m =>
    sInf {len : ℕ | hasMatching n m len}
  let period : ℕ → ℕ := fun n =>
    Finset.univ.prod (fun i : Fin (Nat.primeCounting n) => Nat.nth Nat.Prime i.val)
  let mean : ℕ → ℝ := fun n =>
    (Finset.univ.sum (fun i : Fin (period n) => (minLength n (i.val + 1) : ℝ))) /
      (period n : ℝ)
  ∀ B : ℝ, ∃ n : ℕ, 2 ≤ n ∧ B < mean n / (n : ℝ)
