/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
import LeanSchrodingerPoissonDerivation.ChoquardCoulombTail
import LeanSchrodingerPoissonDerivation.GroundStateSampling

/-! # Whole-lattice norms for one fixed nonzero radial profile -/

namespace C19SchrodingerPoisson

open Set Filter Complex LeanDirac Stage1Native.SharedAction
open scoped Topology BigOperators
noncomputable section

private theorem radial_cubic_of_exponential (u : ℝ → ℝ) (a R k : ℝ)
    (ha : 0 < a) (hR : 0 < R) (hk : 0 < k)
    (hu : ∀ r ≥ 0, 0 ≤ u r ∧ u r ≤ a)
    (hTail : ∀ r ≥ R, r*u r ≤ (R*u R)*Real.exp (-k*(r-R))) :
    ∃ K > 0, ∀ r ≥ 0, u r ≤ K/(1+r)^3 := by
  let B := R*u R*Real.exp (k*R)
  have hB : 0 ≤ B := mul_nonneg (mul_nonneg hR.le (hu R hR.le).1) (Real.exp_pos _).le
  let S := max R 1
  let K := a*(1+S)^3+16*B/k^2
  have hS : 1 ≤ S := le_max_right _ _
  have hK : 0 < K := add_pos_of_pos_of_nonneg (by positivity)
    (div_nonneg (mul_nonneg (by norm_num) hB) (sq_nonneg _))
  refine ⟨K,hK,fun r hr => (le_div_iff₀ (by positivity : 0 < (1+r)^3)).2 ?_⟩
  rcases le_total r S with hs | hs
  · have hPow := pow_le_pow_left₀ (show 0 ≤ 1+r by positivity)
      (show 1+r ≤ 1+S by linarith only [hs]) 3
    exact (mul_le_mul (hu r hr).2 hPow (by positivity) ha.le).trans
      (le_add_of_nonneg_right (div_nonneg (mul_nonneg (by norm_num) hB) (sq_nonneg _)))
  · have h₁ := hS.trans hs
    have hT := hTail r ((le_max_left R 1).trans hs)
    have he : Real.exp (-k*(r-R)) = Real.exp (k*R)*Real.exp (-(k*r)) := by
      rw [← Real.exp_add]
      congr 1
      ring
    rw [he,← mul_assoc] at hT
    have hE : (k*r)^2/2 * Real.exp (-(k*r)) ≤ 1 := by
      rw [Real.exp_neg,← div_eq_mul_inv]
      apply (div_le_iff₀ (Real.exp_pos _)).2
      have h := Real.pow_div_factorial_le_exp (k*r) (mul_nonneg hk.le hr) 2
      norm_num [Nat.factorial] at h
      simpa using h
    have hU : r^3*u r ≤ 2*B/k^2 := by
      apply (le_div_iff₀ (sq_pos_of_pos hk)).2
      calc
        r^3*u r*k^2 = (k*r)^2*(r*u r) := by ring
        _ ≤ (k*r)^2*(B*Real.exp (-(k*r))) :=
          mul_le_mul_of_nonneg_left hT (sq_nonneg _)
        _ = (2*B)*((k*r)^2/2*Real.exp (-(k*r))) := by ring
        _ ≤ 2*B := by simpa only [mul_one] using
          (mul_le_mul_of_nonneg_left hE (mul_nonneg (by norm_num) hB))
    calc
      u r*(1+r)^3 ≤ u r*(2*r)^3 :=
        mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (by positivity) (by linarith only [h₁]) 3) (hu r hr).1
      _ = 8*(r^3*u r) := by ring
      _ ≤ 16*B/k^2 := by
        have h := mul_le_mul_of_nonneg_left hU (by norm_num : (0:ℝ) ≤ 8)
        convert h using 1
        ring
      _ ≤ K := le_add_of_nonneg_left (by positivity)

private theorem radial_linear_of_coulomb (w : ℝ → ℝ) (W C R : ℝ) (hW : 1 < W)
    (hC : 0 < C) (hR : 0 < R) (hBox : ∀ r ≥ 0, 0 ≤ w r ∧ w r ≤ W)
    (hTail : ∀ r ≥ R, W-w r ≤ C/r) :
    ∃ K > 0, ∀ r ≥ 0, W-w r ≤ K/(1+r) := by
  let S := max R 1
  let K := W*(1+S)+2*C
  have hW₀ := zero_lt_one.trans hW
  have hS : 1 ≤ S := le_max_right _ _
  have hK : 0 < K := by positivity
  refine ⟨K,hK,fun r hr => (le_div_iff₀ (by positivity : 0 < 1+r)).2 ?_⟩
  rcases le_total r S with hs | hs
  · have h := mul_le_mul (show W-w r ≤ W by linarith only [(hBox r hr).1])
      (show 1+r ≤ 1+S by linarith only [hs]) (by positivity) hW₀.le
    exact h.trans (le_add_of_nonneg_right (show 0 ≤ 2*C by positivity))
  · have h₁ := hS.trans hs
    have hr₀ := zero_lt_one.trans_le h₁
    have h := (le_div_iff₀ hr₀).1 (hTail r ((le_max_left R 1).trans hs))
    calc
      (W-w r)*(1+r) ≤ (W-w r)*(2*r) :=
        mul_le_mul_of_nonneg_left (by linarith only [h₁]) (sub_nonneg.mpr (hBox r hr).2)
      _ ≤ 2*C := by linarith only [h]
      _ ≤ K := le_add_of_nonneg_left (by positivity)

private def siteRadius (i : CubicSite) : ℝ :=
  Real.sqrt (∑ j : Fin 3, (i j:ℝ)^2)

private theorem lattice_taxicab_le_radius (i : CubicSite) :
    latticeTaxicab i ≤ 3*siteRadius i := by
  have h (j : Fin 3) : ((i j).natAbs:ℝ) ≤ siteRadius i := by
    have hAbs : |(i j:ℝ)| = ((i j).natAbs:ℝ) := by
      rw [← Int.cast_abs,Int.abs_eq_natAbs]
      exact Int.cast_natCast _
    rw [← hAbs,siteRadius]
    refine Real.le_sqrt_of_sq_le ?_
    rw [sq_abs]
    exact Finset.single_le_sum (f := fun k => (i k:ℝ)^2)
      (fun k _ => sq_nonneg (i k:ℝ)) (Finset.mem_univ j)
  unfold latticeTaxicab
  calc
    _ ≤ ∑ _ : Fin 3, siteRadius i := Finset.sum_le_sum (fun j _ => h j)
    _ = 3*siteRadius i := by simp

private theorem matter_sample_envelope (u : ℝ → ℝ) (K d : ℝ)
    (hK : 0 ≤ K) (hd : 0 < d)
    (hu : ∀ r ≥ 0, 0 ≤ u r ∧ u r ≤ K/(1+r)^3) (i : CubicSite) :
    ‖((6*Real.sqrt 2/19)*d^4*u (d^2*siteRadius i) : ℝ)‖ ≤
      27*K*d^4/(1+d^2*latticeTaxicab i)^3 := by
  let r := d^2*siteRadius i
  have hr : 0 ≤ r := mul_nonneg (sq_nonneg _) (Real.sqrt_nonneg _)
  have ha : 0 ≤ 6*Real.sqrt 2/19 := by positivity
  have hb : 6*Real.sqrt 2/19 ≤ (1:ℝ) := by
    have hsq : (Real.sqrt 2)^2 = (2:ℝ) := Real.sq_sqrt (by norm_num)
    nlinarith only [hsq, Real.sqrt_nonneg (2:ℝ), sq_nonneg (Real.sqrt 2-2)]
  have hTax := mul_le_mul_of_nonneg_left (lattice_taxicab_le_radius i) (sq_nonneg d)
  have hD : 1+d^2*latticeTaxicab i ≤ 3*(1+r) := by
    dsimp only [r]
    linarith only [hTax]
  have hN : 0 ≤ 1+d^2*latticeTaxicab i := by
    have := latticeTaxicab_nonneg i
    positivity
  change ‖(6*Real.sqrt 2/19)*d^4*u r‖ ≤ _
  rw [Real.norm_of_nonneg (mul_nonneg (mul_nonneg ha (pow_nonneg hd.le _)) (hu r hr).1)]
  apply (le_div_iff₀ (pow_pos (zero_lt_one.trans_le
    (le_add_of_nonneg_right (mul_nonneg (sq_nonneg d) (latticeTaxicab_nonneg i)))) _)).2
  have hU := (le_div_iff₀ (pow_pos (by positivity : 0 < 1+r) _)).1 (hu r hr).2
  calc
    _ ≤ ((6*Real.sqrt 2/19)*d^4*u r)*(3*(1+r))^3 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hN hD 3)
        (mul_nonneg (mul_nonneg ha (pow_nonneg hd.le _)) (hu r hr).1)
    _ = (27*d^4*(6*Real.sqrt 2/19))*(u r*(1+r)^3) := by ring
    _ ≤ (27*d^4*(6*Real.sqrt 2/19))*K := mul_le_mul_of_nonneg_left hU (by positivity)
    _ ≤ 27*K*d^4 := by
      have h := mul_le_mul_of_nonneg_left hb (show 0 ≤ 27*d^4*K by positivity)
      linarith only [h]

private theorem regulator_sample_envelope (V : ℝ → ℝ) (K d : ℝ)
    (hK : 0 ≤ K) (hd : 0 < d)
    (hV : ∀ r ≥ 0, 0 ≤ V r ∧ V r ≤ K/(1+r)) (i : CubicSite) :
    ‖((6/19)*d^4*V (d^2*siteRadius i) : ℝ)‖ ≤
      3*K*d^4/(1+d^2*latticeTaxicab i) := by
  let r := d^2*siteRadius i
  have hr : 0 ≤ r := mul_nonneg (sq_nonneg _) (Real.sqrt_nonneg _)
  have hTax := mul_le_mul_of_nonneg_left (lattice_taxicab_le_radius i) (sq_nonneg d)
  have hD : 1+d^2*latticeTaxicab i ≤ 3*(1+r) := by
    dsimp only [r]
    linarith only [hTax]
  change ‖(6/19)*d^4*V r‖ ≤ _
  rw [Real.norm_of_nonneg (by have := (hV r hr).1; positivity)]
  apply (le_div_iff₀ (show 0 < 1+d^2*latticeTaxicab i by
    have := latticeTaxicab_nonneg i
    positivity)).2
  have h := (le_div_iff₀ (by positivity : 0 < 1+r)).1 (hV r hr).2
  calc
    _ ≤ ((6/19)*d^4*V r)*(3*(1+r)) :=
      mul_le_mul_of_nonneg_left hD (by have := (hV r hr).1; positivity)
    _ = (18/19)*d^4*(V r*(1+r)) := by ring
    _ ≤ (18/19)*d^4*K := mul_le_mul_of_nonneg_left h (by positivity)
    _ ≤ 3*K*d^4 := by
      have h' := mul_le_mul_of_nonneg_left (by norm_num : (18/19:ℝ) ≤ 3)
        (mul_nonneg (pow_nonneg hd.le 4) hK)
      linarith only [h']

/-- The same nonzero shot gives both whole-lattice norm budgets with one
    fixed dilation before refinement. This uses the physical radial
    coordinate in lattice samples. -/
theorem choquard_radial_sample_budgets :
    ∃ a > 0, ∃ t₀ : ℝ, ∃ W > 1, ∃ b : ℝ, 0 < b ∧ b ≤ 1 ∧
      ∀ t : ℝ, 0 < t → t ≤ 1 →
        let d := b*t
        let f := choquardRadialPath a t₀
        let p : Profile CubicSite := fun i => (((6*Real.sqrt 2/19)*d^4*(f (d^2*siteRadius i)).1 : ℝ):ℂ)
        let c : Profile CubicSite := fun i => ((19-(6/19)*d^4*(W-(f (d^2*siteRadius i)).2.1) : ℝ):ℂ)
        SpatialBound 3 p (t^2/4864) ∧ SpatialBound 2 p 1 ∧
        SpatialBound 6 (fun i => c i-19) 1 ∧
        (∀ i, ‖p i‖ ≤ t^4 ∧ ‖c i-19‖ ≤ t^4/1216) ∧
        Tendsto p cofinite (𝓝 0) ∧ Tendsto c cofinite (𝓝 19) ∧
        ‖p (fun _ => 0)‖/(t^4) = (6*Real.sqrt 2/19)*b^4*a := by
  obtain ⟨a,ha,t₀,H,hA,hG,⟨R,hR,k,hk,hTail⟩,W,hW,C,hC,T,hT,_,hCoulomb⟩ :=
    choquard_exists_localized_radial_profile
  let f := choquardRadialPath a t₀
  let u := fun r => (f r).1
  let w := fun r => (f r).2.1
  let J := fun r => (f r).2.2.1
  have hU (r : ℝ) (hr : 0 ≤ r) : 0 ≤ u r ∧ u r ≤ a := by
    rcases eq_or_lt_of_le hr with h | h
    · subst r
      change 0 ≤ (f 0).1 ∧ (f 0).1 ≤ a
      rw [hA]
      exact ⟨ha.le,le_rfl⟩
    · refine ⟨?_,?_⟩
      · have hp := (hG (Real.log r)).2.1
        change 0 ≤ (choquardRadialPath a t₀ r).1
        simp only [choquardRadialPath,ite_eq_right (not_le_of_gt h)]
        exact hp.le
      · have hAnti := antitoneOn_of_hasDerivWithinAt_nonpos (f' := fun s => J s/s^2)
          (convex_Icc (0:ℝ) r) (H r).uContinuous
          (by rw [interior_Icc]; exact fun s hs => ((H r).uRate s hs).hasDerivWithinAt)
          (by
            rw [interior_Icc]
            intro s hs
            have hp := (hG (Real.log s)).2.2
            apply div_nonpos_of_nonpos_of_nonneg _ (sq_nonneg s)
            change (choquardRadialPath a t₀ s).2.2.1 ≤ 0
            simp only [choquardRadialPath,ite_eq_right (not_le_of_gt hs.1)]
            exact (mul_neg_of_pos_of_neg hs.1 hp).le)
        have h' := hAnti ⟨le_rfl,hr⟩ ⟨hr,le_rfl⟩ hr
        change u r ≤ (f 0).1 at h'
        rwa [hA] at h'
  have hBox (r : ℝ) (hr : 0 ≤ r) : 0 ≤ w r ∧ w r ≤ W := by
    have hM := (H r).potential_monotone ⟨le_rfl,hr⟩ ⟨hr,le_rfl⟩ hr
    rw [(H r).wZero] at hM
    let L := max T r
    have hrL : r ≤ L := le_max_right T r
    have hTL : T ≤ L := le_max_left T r
    have hWL := sub_nonneg.mp (hCoulomb L hTL).1
    exact ⟨hM,((H L).potential_monotone ⟨hr,hrL⟩ ⟨hr.trans hrL,le_rfl⟩ hrL).trans hWL⟩
  obtain ⟨Ku,hKu,hu⟩ := radial_cubic_of_exponential u a R k ha hR hk hU hTail
  obtain ⟨Kv,hKv,hv⟩ := radial_linear_of_coulomb w W C T hW hC hT hBox
    (fun r hr => (hCoulomb r hr).2.1)
  let K := 27*Ku+3*Kv
  have hK : 0 ≤ K := by positivity
  obtain ⟨b,hb,hb₁,hB⟩ := exists_fixed_dilation_for_sample_norms K hK
  refine ⟨a,ha,t₀,W,hW,b,hb,hb₁,fun t ht ht₁ => ?_⟩
  let d := b*t
  let p : Profile CubicSite := fun i => (((6*Real.sqrt 2/19)*d^4*u (d^2*siteRadius i) : ℝ):ℂ)
  let c : Profile CubicSite := fun i => ((19-(6/19)*d^4*(W-w (d^2*siteRadius i)) : ℝ):ℂ)
  have hd : 0 < d := mul_pos hb ht
  have hp (i : CubicSite) : ‖p i‖ ≤ K*d^4/(1+d^2*latticeTaxicab i)^3 := by
    have hi := latticeTaxicab_nonneg i
    simpa only [p,Complex.norm_real] using (matter_sample_envelope u Ku d hKu.le hd
      (fun r hr => ⟨(hU r hr).1, hu r hr⟩) i).trans
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
        (le_add_of_nonneg_right (show 0 ≤ 3*Kv by positivity)) (pow_nonneg hd.le 4)) (by positivity))
  have hc (i : CubicSite) : ‖c i-19‖ ≤ K*d^4/(1+d^2*latticeTaxicab i) := by
    have hi := latticeTaxicab_nonneg i
    have he : c i - 19 = -(((6/19)*d^4*(W-w (d^2*siteRadius i)) : ℝ):ℂ) := by
      unfold c
      push_cast
      ring
    rw [he,norm_neg,Complex.norm_real]
    exact (regulator_sample_envelope (fun r => W-w r) Kv d hKv.le hd
      (fun r hr => ⟨sub_nonneg.mpr (hBox r hr).2,hv r hr⟩) i).trans
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
        (le_add_of_nonneg_left (show 0 ≤ 27*Ku by positivity)) (pow_nonneg hd.le 4)) (by positivity))
  obtain ⟨h₃,h₂,h₆,hP⟩ := hB t ht ht₁ p c hp hc
  refine ⟨h₃,h₂,h₆,hP,?_,?_,?_⟩
  · exact tendsto_of_radial_sample_decay (d^2) (K*d^4) (sq_pos_of_pos hd) (by positivity)
      3 (by decide) p hp
  · have hFar := tendsto_of_radial_sample_decay (d^2) (K*d^4) (sq_pos_of_pos hd) (by positivity)
      1 (by decide) (fun i => c i-19) (by simpa using hc)
    simpa only [sub_add_cancel,zero_add] using hFar.add_const (19:ℂ)
  · change ‖p (fun _ => 0)‖/t^4 = _
    have hz : siteRadius (fun _ => 0) = 0 := by simp [siteRadius]
    have hAt : u 0 = a := hA
    rw [show p (fun _ => 0) = (((6*Real.sqrt 2/19)*d^4*a : ℝ):ℂ) by
      dsimp only [p]
      rw [hz,mul_zero,hAt],Complex.norm_real,Real.norm_of_nonneg (by positivity)]
    dsimp only [d]
    rw [mul_pow]
    field_simp [ht.ne']

end
end C19SchrodingerPoisson
