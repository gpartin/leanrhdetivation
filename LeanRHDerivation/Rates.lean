module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

@[expose] public section

/-! Comparison of the leading local rates on common support.
The applicability of either divisibility theorem is a separate question. -/
noncomputable section
namespace LeanRHDerivation

def heightTwo (p : ℝ) : ℝ := p / (p^2 - 1)
def heightOne (p : ℝ) : ℝ := (p - 1) / p^2

theorem rate_gap (p : ℝ) (hp : 2 ≤ p) :
    heightTwo p - heightOne p = (p^2 + p - 1) / (p^2 * (p^2 - 1)) := by
  have h : 0 < p^2 - 1 := by nlinarith
  have hp' : 0 < p := by linarith
  unfold heightTwo heightOne
  field_simp
  ring

theorem rate_comparison (p : ℝ) (hp : 2 ≤ p) :
    heightOne p ≤ heightTwo p ∧
    (p - 1) * (heightTwo p - heightOne p) ≤ 2 * heightOne p := by
  have h : 0 < p^2 - 1 := by nlinarith
  have hp' : 0 < p := by linarith
  have h1 : 0 < p - 1 := by linarith
  constructor
  · rw [← sub_nonneg, rate_gap p hp]
    exact div_nonneg (by nlinarith) (by positivity)
  · rw [rate_gap p hp, heightOne]
    field_simp
    nlinarith

/-- For any nonnegative weights on the SAME finite set above X, the relative
gap is at most 2/(X-1). The division-free form also works for empty sets. -/
theorem common_window (S : Finset ℕ) (w : ℕ → ℝ) (X : ℝ)
    (hx : 2 ≤ X) (hs : ∀ p ∈ S, X ≤ (p : ℝ)) (hw : ∀ p ∈ S, 0 ≤ w p) :
    let A := ∑ p ∈ S, w p * heightTwo p
    let B := ∑ p ∈ S, w p * heightOne p
    B ≤ A ∧ (X - 1) * (A - B) ≤ 2 * B := by
  dsimp only
  constructor
  · exact Finset.sum_le_sum fun p h =>
      mul_le_mul_of_nonneg_left (rate_comparison p (hx.trans (hs p h))).1 (hw p h)
  · rw [← Finset.sum_sub_distrib, Finset.mul_sum, Finset.mul_sum]
    apply Finset.sum_le_sum
    intro p h
    obtain ⟨hl, hu⟩ := rate_comparison p (hx.trans (hs p h))
    have hi := (mul_le_mul_of_nonneg_right (sub_le_sub_right (hs p h) 1)
      (sub_nonneg.mpr hl)).trans hu
    rw [← mul_sub, mul_left_comm, mul_left_comm (2 : ℝ)]
    exact mul_le_mul_of_nonneg_left hi (hw p h)

/-- A sufficient surplus for the lower leading rate to cover a cost C.
All rounding losses and other costs must be charged explicitly by the caller. -/
theorem transfer_surplus (S : Finset ℕ) (w : ℕ → ℝ) (X C : ℝ)
    (hx : 2 ≤ X) (hs : ∀ p ∈ S, X ≤ (p : ℝ)) (hw : ∀ p ∈ S, 0 ≤ w p)
    (margin : (X + 1) * C < (X - 1) * ∑ p ∈ S, w p * heightTwo p) :
    C < ∑ p ∈ S, w p * heightOne p := by
  have gap := (common_window S w X hx hs hw).2
  by_contra! h
  have bad := mul_le_mul_of_nonneg_left h (show 0 ≤ X + 1 by linarith)
  linarith

end LeanRHDerivation
