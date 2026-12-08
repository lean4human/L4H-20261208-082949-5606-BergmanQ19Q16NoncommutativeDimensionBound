import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

universe u v

/-- Every product of one common positive length vanishes.
A list of length `k` contributes `k` factors before the last factor `z`. -/
def bergmanQ19Q16Nilpotent {F : Type u} {R : Type v}
    [Field F] [AddCommGroup R] [Module F R]
    (mul : R →ₗ[F] R →ₗ[F] R) : Prop :=
  ∃ k : ℕ, ∀ (xs : List R) (z : R), xs.length = k →
    xs.foldr (fun x y => mul x y) z = 0

/-- Bergman's Question 19 applied to the dimension bound of Question 16.
For positive `n`, folding `n - 1` copies onto the last copy gives the
`n`th power using multiplication alone. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type u) [Field F] [IsAlgClosed F]
    (R : Type v) [AddCommGroup R] [Module F R] [FiniteDimensional F R]
    (mul : R →ₗ[F] R →ₗ[F] R),
    (∀ x y z : R, mul (mul x y) z = mul x (mul y z)) →
    bergmanQ19Q16Nilpotent mul →
    ∀ (V : Submodule F R) (n : ℕ), 0 < n →
      (∀ x ∈ V, x ≠ 0 →
        (List.replicate (n - 1) x).foldr (fun y z => mul y z) x ≠ 0) →
      n * Module.finrank F V ≤ Module.finrank F R
