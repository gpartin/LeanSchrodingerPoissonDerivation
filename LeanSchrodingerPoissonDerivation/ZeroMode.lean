/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
module

public import LeanSchrodingerPoissonDerivation.Bounds

/-! # The constant spatial mode on a finite lattice -/

@[expose] public section
namespace C19SchrodingerPoisson

open LeanDirac C19Core.CoarseGraining Complex
noncomputable section

variable {Site : Type}

def neighborEquiv (g : C19Lattice Site) (n : C19Neighbor) : Site ≃ Site where
  toFun i := g.neighbor i n
  invFun i := g.neighbor i (c19Reverse n)
  left_inv i := g.neighbor_reverse i n
  right_inv i := by simpa only [c19_reverse_involutive] using g.neighbor_reverse i (c19Reverse n)

theorem sum_stencil_zero [Fintype Site] (g : C19Lattice Site) (A : Profile Site) :
    ∑ i, stencil g A i = 0 := by
  classical
  simp only [stencil, spectralRulerForce]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro n _
  simp only [Complex.real_smul, ← Finset.mul_sum, Finset.sum_sub_distrib]
  have h : (∑ i, A (g.neighbor i n)) = ∑ i, A i :=
    (neighborEquiv g n).sum_comp A
  rw [h, sub_self, mul_zero]

/-- The zero mode sees the entire positive matter load, irrespective of the
chosen candidate regulator profile. -/
theorem summed_poisson_residual [Fintype Site] (g : C19Lattice Site) (e : ℝ)
    (A V : Profile Site) :
    (∑ i, (19 * (normSq (A i) : ℂ) - scaledStencil g e V i).re) =
      19 * ∑ i, normSq (A i) := by
  have h : ∑ i, scaledStencil g e V i = 0 := by
    simp only [scaledStencil, ← Finset.sum_div, sum_stencil_zero, zero_div]
  have hRe : (∑ i, (scaledStencil g e V i).re) = 0 := by
    simpa using congrArg Complex.re h
  simp_rw [sub_re, show ∀ a : ℝ, ((19 : ℂ) * (a : ℂ)).re = 19 * a by
    intro a
    norm_num [Complex.mul_re]]
  rw [Finset.sum_sub_distrib, hRe, sub_zero, Finset.mul_sum]

/-- An unneutralized positive source cannot solve the finite-period Poisson
row. A decaying infinite-domain inverse or a derived mean equation is needed. -/
theorem periodic_poisson_zero_source [Fintype Site] (g : C19Lattice Site) (e : ℝ)
    (A V : Profile Site)
    (h : ∀ i, scaledStencil g e V i = 19 * (normSq (A i) : ℂ)) :
    ∀ i, A i = 0 := by
  classical
  have hm := summed_poisson_residual g e A V
  simp only [h, sub_self, zero_re, Finset.sum_const_zero, zero_eq_mul,
    OfNat.ofNat_ne_zero, false_or] at hm
  intro i
  have hi : normSq (A i) ≤ ∑ j, normSq (A j) := by
    exact Finset.single_le_sum (fun j _ => normSq_nonneg (A j)) (Finset.mem_univ i)
  rw [hm] at hi
  exact normSq_eq_zero.mp (le_antisymm hi (normSq_nonneg _))

end
end C19SchrodingerPoisson
