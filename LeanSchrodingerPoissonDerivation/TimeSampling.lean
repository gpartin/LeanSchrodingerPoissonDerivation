/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
module

public import LeanSchrodingerPoissonDerivation.Consistency

/-! # Independent temporal sampling bounds for the reference profiles -/

@[expose] public section
namespace C19SchrodingerPoisson

open Set
noncomputable section

/-- Taylor's theorem on the single interval from x to x+d. -/
theorem real_first_order_remainder (f : ℝ → ℝ) (x d M : ℝ)
    (hs : ContDiff ℝ 2 f) (hM : ∀ y, |iteratedDeriv 2 f y| ≤ M) :
    |f (x + d) - f x - d * deriv f x| ≤ (M / 2) * d^2 := by
  rcases eq_or_ne d 0 with rfl | hd
  · simp
  have hxy : x ≠ x + d := by
    intro hz
    apply hd
    linarith
  have hu : UniqueDiffOn ℝ (uIcc x (x + d)) := uniqueDiffOn_uIcc hxy
  have hxmem : x ∈ uIcc x (x + d) := left_mem_uIcc
  have h0 : iteratedDerivWithin 0 f (uIcc x (x + d)) x = iteratedDeriv 0 f x :=
    iteratedDerivWithin_eq_iteratedDeriv hu (hs.contDiffAt.of_le (by norm_num)) hxmem
  have h1 : iteratedDerivWithin 1 f (uIcc x (x + d)) x = iteratedDeriv 1 f x :=
    iteratedDerivWithin_eq_iteratedDeriv hu (hs.contDiffAt.of_le (by norm_num)) hxmem
  have ht : taylorWithinEval f 1 (uIcc x (x + d)) x (x + d) = f x + d * deriv f x := by
    rw [taylor_within_apply]
    norm_num [Finset.sum_range_succ, h0, h1, iteratedDeriv_zero, iteratedDeriv_one]
  obtain ⟨y, _, hr⟩ := taylor_mean_remainder_lagrange_iteratedDeriv (n := 1)
    hxy hs.contDiffOn
  rw [ht] at hr
  norm_num at hr
  have hr' : f (x + d) - f x - d * deriv f x = iteratedDeriv 2 f y * d^2 / 2 := by
    linear_combination hr
  rw [hr', abs_div, abs_mul, abs_of_nonneg (sq_nonneg d), abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  calc
    _ ≤ M * d^2 / 2 := div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (hM y) (sq_nonneg d)) (by norm_num)
    _ = _ := by ring

def timeDerivative (f : ℝ → ℂ) (x : ℝ) : ℂ :=
  ⟨deriv (fun y => (f y).re) x, deriv (fun y => (f y).im) x⟩

theorem complex_first_order_remainder (f : ℝ → ℂ) (x d Mr Mi : ℝ)
    (hr : ContDiff ℝ 2 (fun y => (f y).re)) (hi : ContDiff ℝ 2 (fun y => (f y).im))
    (hMr : ∀ y, |iteratedDeriv 2 (fun z => (f z).re) y| ≤ Mr)
    (hMi : ∀ y, |iteratedDeriv 2 (fun z => (f z).im) y| ≤ Mi) :
    ‖f (x + d) - f x - (d : ℂ) * timeDerivative f x‖ ≤ (Mr + Mi) / 2 * d^2 := by
  have hre := real_first_order_remainder _ x d Mr hr hMr
  have him := real_first_order_remainder _ x d Mi hi hMi
  refine (Complex.norm_le_abs_re_add_abs_im _).trans ?_
  simp only [Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, add_zero, timeDerivative]
  calc
    _ ≤ Mr / 2 * d^2 + Mi / 2 * d^2 := add_le_add hre him
    _ = _ := by ring

/-- The slow regulator time numerator is quadratic in the slow time step.
No assumption about the field equations is needed for this sampling bound. -/
theorem real_centered_second_remainder (f : ℝ → ℝ) (x d M : ℝ)
    (hs : ContDiff ℝ 2 f) (hM : ∀ y, |iteratedDeriv 2 f y| ≤ M) :
    |f (x + d) - 2 * f x + f (x - d)| ≤ M * d^2 := by
  have hr := real_first_order_remainder f x d M hs hM
  have hl := real_first_order_remainder f x (-d) M hs hM
  have hsum : f (x + d) - 2 * f x + f (x - d) =
      (f (x + d) - f x - d * deriv f x) +
      (f (x + -d) - f x - (-d) * deriv f x) := by
    rw [sub_eq_add_neg x d]
    ring
  rw [hsum]
  calc
    _ ≤ _ := abs_add_le _ _
    _ ≤ M / 2 * d^2 + M / 2 * (-d)^2 := add_le_add hr hl
    _ = _ := by ring

end
end C19SchrodingerPoisson
