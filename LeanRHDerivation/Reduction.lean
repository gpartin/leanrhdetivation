module

public import LeanRHDerivation.Geometry

/-! A reduction for the unrestricted two-layer dynamics, with no arithmetic
assumption on the previous layer. -/
@[expose] public section
namespace LeanRHDerivation
open LeanDirac LeanGauge

variable {S : Type} [Fintype S]

/-- For fixed current data, every next layer comes from a previous layer. -/
theorem unrestricted_next (g : C19Lattice S) (h : ℝ) (now : State S)
    (P : State S → Prop) :
    (∀ old, P (advance h (c19Bond g) old now)) ↔ ∀ nextState, P nextState := by
  constructor
  · intro hall q
    simpa only [advance_reverse] using hall (advance h (c19Bond g) q now)
  · exact fun hall _ => hall _

/-- For any two integer readouts of the next layer, a common modulus on every
direction pair is equivalent to the same modulus on the three input axes for
arbitrary states. This leaves restricted families and multi-time data open. -/
theorem unrestricted_minors_iff (g : C19Lattice S) (h : ℝ) (now : State S)
    (x y : State S → Fin 3 → ℤ) (d : ℤ) :
    (∀ old, let q := advance h (c19Bond g) old now
            ∀ a b, d ∣ minor (sample (x q)) (sample (y q)) a b) ↔
    (∀ q, ∀ i j, d ∣ minor (x q) (y q) i j) := by
  exact (unrestricted_next g h now
    (fun q => ∀ a b, d ∣ minor (sample (x q)) (sample (y q)) a b)).trans
    (forall_congr' fun q => minors_dvd_iff (x q) (y q) d)

end LeanRHDerivation
