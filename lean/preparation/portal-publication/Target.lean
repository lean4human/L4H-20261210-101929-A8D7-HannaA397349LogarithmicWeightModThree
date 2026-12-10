import Mathlib

noncomputable def hannaA397349Aux : ℕ → ℤ := fun n => Nat.strongRecOn n (fun n rec =>
  if n ≤ 1 then 0 else
    Finset.sum (Finset.range (n - 1)) (fun j =>
      (if _h : j + 1 < n then
        (if j + 1 = 1 then 1 else (3 * (j + 1 : ℤ)^2 - 1) * rec (j + 1) (by omega)) *
        (if n - (j + 1) ≤ 1 then 1 else 3 * (n - (j + 1) : ℤ) * rec (n - (j + 1)) (by omega))
       else 0))
  )

noncomputable def hannaA397349Term (n : ℕ) : ℤ := if n = 1 then 1 else (3 * (n : ℤ)^2 - 1) * hannaA397349Aux n

def wishpool_target_prop : Prop :=
    ∀ n : ℕ, 1 ≤ n → hannaA397349Term n % 3 = if n % 2 = 1 then 1 else 2
