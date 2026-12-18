module

public import C19Core

@[expose] public section

/-! Exact information retained by the V3.7 directional measurements. -/
namespace LeanRHDerivation
open LeanDirac

def weight (b : C19Neighbor) : ℤ := if b.val < 6 then 2 else 1

theorem weight_eq (b : C19Neighbor) : (weight b : ℝ) = c19Weight b := by
  simp [weight, c19Weight]

theorem frame : ∀ i j : Fin 3,
    (∑ b : C19Neighbor, weight b * c19Coord i b * c19Coord j b) =
      if i = j then 12 else 0 := by decide +kernel

def sample (x : Fin 3 → ℤ) (b : C19Neighbor) : ℤ := ∑ i, c19Coord i b * x i

theorem recover (x : Fin 3 → ℤ) (i : Fin 3) :
    sample x ⟨2 * i.val, by omega⟩ = x i := by
  fin_cases i <;> simp [sample, Fin.sum_univ_succ, c19Coord]

/-- Adding all C19 directions preserves the common divisors exactly. -/
theorem sample_dvd_iff (x : Fin 3 → ℤ) (d : ℤ) :
    (∀ b, d ∣ sample x b) ↔ (∀ i, d ∣ x i) := by
  constructor
  · intro h i
    rw [← recover x i]
    exact h _
  · intro h b
    exact Finset.dvd_sum fun i _ => dvd_mul_of_dvd_right (h i) _

/-- The same limitation applies to every pair of directions taken together. -/
def minor {ι : Type} (x y : ι → ℤ) (i j : ι) : ℤ := x i * y j - x j * y i

theorem minors_dvd_iff (x y : Fin 3 → ℤ) (d : ℤ) :
    (∀ a b, d ∣ minor (sample x) (sample y) a b) ↔
    (∀ i j, d ∣ minor x y i j) := by
  constructor
  · intro h i j
    simpa only [minor, recover] using
      h ⟨2 * i.val, by omega⟩ ⟨2 * j.val, by omega⟩
  · intro h a b
    have expand : minor (sample x) (sample y) a b =
        ∑ i, ∑ j, c19Coord i a * c19Coord j b * minor x y i j := by
      simp only [minor, sample, Fin.sum_univ_succ, Finset.univ_eq_empty,
        Finset.sum_empty]
      ring
    rw [expand]
    exact Finset.dvd_sum fun i _ =>
      Finset.dvd_sum fun j _ => dvd_mul_of_dvd_right (h i j) _

end LeanRHDerivation
