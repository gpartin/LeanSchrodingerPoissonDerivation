/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
import LeanSchrodingerPoissonDerivation.FiniteHorizonInvariant

/-! # Actual compensated energy of the finite-window witness -/

namespace C19SchrodingerPoisson

open Complex Finset LeanDirac Stage1Native.SharedAction LeanGauge.Matter
noncomputable section

private theorem witness_link_upper (h : ℝ) (z : ℂ) (u v : Profile CubicSite) {R : ℝ}
    (hh : 0 < h) (hR : 0 ≤ R)
    (hu : Summable (bondPair infiniteC19 u u)) (hv : Summable (bondPair infiniteC19 v v))
    (huB : totalBondSq u ≤ (5*R)^2) (hvB : totalBondSq v ≤ (5*R)^2)
    (hΔ : SpatialBound 2 (fun i => v i-z*u i) (2*h*R)) :
    Summable (linkEnergy infiniteC19 h z u v) ∧ (∑' i, linkEnergy infiniteC19 h z u v i) ≤ 29*R^2 := by
  let k i := ‖v i-z*u i‖^2/h^2
  let b := bondPair infiniteC19 u v
  have hks : Summable k := hΔ.summable_power.div_const _
  obtain ⟨hba,hb⟩ := total_bond_cross u v hu hv
  have hbs : Summable b := Summable.of_norm (by simpa only [Real.norm_eq_abs] using hba)
  have hx : (∑' i, b i) ≤ (5*R)^2 := by
    refine (Summable.tsum_le_tsum (fun i => le_abs_self (b i)) hbs hba).trans (hb.trans ?_)
    have h₁ := Real.sqrt_le_sqrt huB
    have h₂ := Real.sqrt_le_sqrt hvB
    rw [Real.sqrt_sq (by positivity : 0 ≤ 5*R)] at h₁ h₂
    simpa only [pow_two] using mul_le_mul h₁ h₂ (Real.sqrt_nonneg _) (by positivity : 0 ≤ 5*R)
  have hk : (∑' i, k i) ≤ 4*R^2 := by
    simp only [k,tsum_div_const]
    apply (div_le_iff₀ (sq_pos_of_pos hh)).mpr
    have hd := Real.tsum_le_of_sum_le (fun i => sq_nonneg ‖v i-z*u i‖) hΔ.2
    nlinarith only [hd]
  have he : linkEnergy infiniteC19 h z u v = k+b := by
    funext i
    simp only [linkEnergy,normSq_eq_norm_sq,Pi.add_apply,k,b]
  rw [he]
  refine ⟨hks.add hbs,?_⟩
  rw [show (∑' i, (k+b) i) = (∑' i, k i)+(∑' i, b i) from hks.tsum_add hbs]
  nlinarith only [hk,hx]

private theorem witness_charge_upper (h eps : ℝ) (z : ℂ) (u : ℕ → Profile CubicSite) (n : ℕ) {R : ℝ}
    (hh : 0 < h) (he : 0 < eps) (he₁ : eps ≤ 1) (hGap : 4*h ≤ |z.im|)
    (hu : SpatialBound 2 (u n) (2*R/eps))
    (hΔ : SpatialBound 2 (carrierMismatch u z n) (2*h*R)) :
    Summable (linkCharge u n) ∧ 4*eps^2*(∑' i, carrierDensity u z n i) ≤ 20*R^2 := by
  have hz : z.im ≠ 0 := by
    have h : 0 < |z.im| := (show 0 < 4*h by positivity).trans_le hGap
    exact abs_pos.mp h
  let Δ := carrierMismatch u z n
  let F i := cross (u n i) (Δ i)
  let a i := normSq (u n i)
  have huI : SpatialBound 2 (fun i => I*u n i) (2*R/eps) := by
    simpa only [norm_I,one_mul] using hu.mul_const I
  have hCross (i : CubicSite) : F i = realPair (I*u n i) (Δ i) := by
    simp [F,cross,realPair,Complex.mul_re,Complex.mul_im]
    ring
  have habsF : Summable (fun i => |F i|) ∧ (∑' i, |F i|) ≤ (2*R/eps)*(2*h*R) := by
    simp_rw [hCross]
    exact huI.abs_pair_sum hΔ
  have ha : Summable a := by simpa only [a,normSq_eq_norm_sq] using hu.summable_power
  have hFs : Summable (fun i => F i/z.im) :=
    (Summable.of_norm (by simpa only [Real.norm_eq_abs] using habsF.1) : Summable F).div_const _
  have hDen : carrierDensity u z n = fun i => a i+F i/z.im := by
    funext i
    have h := carrier_density_split u z hz n i
    change carrierDensity u z n i-a i = F i/z.im at h
    linarith only [h]
  have hSum : Summable (carrierDensity u z n) := by rw [hDen]; exact ha.add hFs
  have hL : Summable (linkCharge u n) := by
    have heq : (fun i => carrierDensity u z n i*z.im) = linkCharge u n := by
      funext i
      unfold carrierDensity
      exact div_mul_cancel₀ _ hz
    rw [← heq]
    exact hSum.mul_right _
  have hAs : (∑' i, a i) ≤ (2*R/eps)^2 := by
    simpa only [a,normSq_eq_norm_sq] using Real.tsum_le_of_sum_le (fun i => sq_nonneg ‖u n i‖) hu.2
  have hF' : (∑' i, F i/z.im) ≤ R^2/eps := by
    have habs : (∑' i, F i/z.im) ≤ (∑' i, |F i|)/|z.im| := by
      have h : (fun i => |F i/z.im|) = fun i => |F i|/|z.im| := by funext i; rw [abs_div]
      have h' : Summable (fun i => |F i/z.im|) := by rw [h]; exact habsF.1.div_const _
      have ht := Summable.tsum_le_tsum (fun i => le_abs_self (F i/z.im)) hFs h'
      simpa only [h,tsum_div_const] using ht
    refine habs.trans ((div_le_div_of_nonneg_right habsF.2 (abs_nonneg _)).trans ?_)
    apply (div_le_iff₀ (abs_pos.mpr hz)).mpr
    have hg := mul_le_mul_of_nonneg_right hGap (show 0 ≤ R^2/eps by positivity)
    calc
      _ = (4*h)*(R^2/eps) := by ring
      _ ≤ _ := by simpa only [mul_comm _ (R^2/eps)] using hg
  refine ⟨hL,?_⟩
  rw [hDen,ha.tsum_add hFs]
  have hε := mul_le_of_le_one_left (sq_nonneg R) he₁
  have hf : 4*eps^2*((2*R/eps)^2+R^2/eps) = 16*R^2+4*eps*R^2 := by
    field_simp [he.ne']; ring
  refine (mul_le_mul_of_nonneg_left (add_le_add hAs hF') (by positivity)).trans ?_
  rw [hf]
  nlinarith only [hε]

private theorem witness_onsite_upper (eps : ℝ) (a b u v : Profile CubicSite) {R : ℝ}
    (he : 0 < eps) (he₁ : eps ≤ 1) (hR : 0 < R) (hSmall : R ≤ eps^2/30000)
    (ha : SpatialBound 3 a R) (hu : SpatialBound 2 u (2*R/eps)) (hv : SpatialBound 6 v (15*R))
    (hb : ∀ i, ‖b i+v i‖ ≤ eps^2/608) :
    Summable (fun i => leadingRelativePotential (a i) (b i) (u i) (v i)) ∧
      (∑' i, leadingRelativePotential (a i) (b i) (u i) (v i)) ≤ R^2 := by
  let f i := leadingRelativePotential (a i) (b i) (u i) (v i)
  have heq (i : CubicSite) : f i =
      19*((b+v) i).re*normSq (u i)+38*(v i).re*realPair (a i) (u i) := by
    simp only [f,leadingRelativePotential,Pi.add_apply,Complex.add_re]; ring
  have hF (s : Finset CubicSite) : (∑ i ∈ s, |f i|) ≤ R^2 := by
    have hw := finite_onsite_work_bound s a (b+v) u v hR (by positivity : 0 ≤ eps^2/608)
      (show 0 < 2*R/eps by positivity) (show 0 < 15*R by positivity) (fun i _ => hb i)
      (ha.2 s) (hu.2 s) (hv.2 s)
    simp only [heq]
    refine hw.trans ?_
    have he2 : eps^2 ≤ eps := by rw [pow_two]; exact mul_le_of_le_one_right he.le he₁
    have hR' : R/eps ≤ 1/30000 := (div_le_iff₀ he).mpr (by linarith only [hSmall,he2])
    have hprod := mul_le_mul_of_nonneg_right hR' (sq_nonneg R)
    have hh : 19*(eps^2/608)*(2*R/eps)^2+38*R*(2*R/eps)*(15*R) =
        (1/8)*R^2+1140*(R/eps)*R^2 := by field_simp [he.ne']; ring
    rw [hh]
    nlinarith only [hprod,sq_nonneg R]
  have hA := summable_of_sum_le (fun i => abs_nonneg (f i)) hF
  have hS : Summable f := Summable.of_norm (by simpa only [Real.norm_eq_abs] using hA)
  exact ⟨hS,(Summable.tsum_le_tsum (fun i => le_abs_self (f i)) hS hA).trans
    (Real.tsum_le_of_sum_le (fun i => abs_nonneg (f i)) hF)⟩

set_option maxHeartbeats 850000 in
/-- One nonzero reference, actual native links, and a quantitative energy
    cap on the whole prescribed finite window. -/
theorem point_reference_finite_window_energy (h eps : ℝ) (z : ℂ) (mu : ℝ) (carrier : Carrier h z mu)
    (hh : 0 < h) (hh₁ : h ≤ 1) (he : 0 < eps) (he₁ : eps ≤ 1) (hGap : 4*h ≤ |z.im|)
    (N : ℕ) {R : ℝ} (hR : 0 < R) (hRsmall : R ≤ eps^2/30000) :
    ∃ a > 0, let live := pointCarrierLive h a z
      let ref := pointCarrierReference a z
      let u := fun j i => (live j).1 i-(ref j).1 i
      let v := fun j i => (live j).2 i-(ref j).2 i
      UniformPointReference h a z R ∧ (ref 0).1 0 ≠ 0 ∧
      (∀ n ≤ N, IncomingEnergyBounds h eps z u v n R ∧
        RelativeLinkSummable h z live ref n ∧ liveRelativeEnergy h eps z live ref n ≤ 80*R^2) ∧
      (∀ n ≤ N+1, ∀ i, ‖(live n).2 i-19‖ ≤ eps^2/608) := by
  obtain ⟨a,ha,href,hp₀,hstate,hweak⟩ := point_reference_finite_window h eps z mu carrier hh hh₁ he he₁
    N hR hRsmall
  let live := pointCarrierLive h a z
  let ref := pointCarrierReference a z
  let u := fun j i => (live j).1 i-(ref j).1 i
  let v := fun j i => (live j).2 i-(ref j).2 i
  have hinit (p : ℕ) (hp : p ≠ 0) {M : ℝ} (hM : 0 ≤ M) : SpatialBound p (0 : Profile CubicSite) M := by
    exact ⟨hM,fun s => by simp only [Pi.zero_apply,norm_zero,zero_pow hp,sum_const_zero]; positivity⟩
  have hzeroB : Summable (bondPair infiniteC19 (0 : Profile CubicSite) 0) ∧ totalBondSq 0 ≤ (5*R)^2 := by
    have h : bondPair infiniteC19 (0 : Profile CubicSite) 0 = 0 := by
      funext i
      simp [bondPair,edgeDifference,realPair]
    refine ⟨by rw [h]; exact summable_zero,?_⟩
    unfold totalBondSq
    rw [h]
    simp only [Pi.zero_apply,tsum_zero]
    positivity
  have hOld (n : ℕ) (hn : n ≤ N+1) : SpatialBound 2 (u n) (2*R/eps) ∧
      SpatialBound 6 (v n) (15*R) ∧
      (Summable (bondPair infiniteC19 (u n) (u n)) ∧ totalBondSq (u n) ≤ (5*R)^2) ∧
      (Summable (bondPair infiniteC19 (v n) (v n)) ∧ totalBondSq (v n) ≤ (5*R)^2) := by
    cases n with
    | zero =>
      have hu : u 0 = 0 := by funext i; exact sub_self _
      have hv : v 0 = 0 := by funext i; exact sub_self _
      rw [hu,hv]
      exact ⟨hinit 2 (by decide) (by positivity),hinit 6 (by decide) (by positivity),hzeroB,hzeroB⟩
    | succ n =>
      have h := hstate n (Nat.le_of_succ_le_succ hn)
      exact ⟨h.matterMiddle,h.regulatorSixth,h.matterBonds,h.regulatorBonds⟩
  have hOn (n : ℕ) (hn : n ≤ N+1) :
      Summable (fun i => onsiteCompensator live ref n i) ∧ (∑' i, onsiteCompensator live ref n i) ≤ R^2 := by
    obtain ⟨hu,hv,_,_⟩ := hOld n hn
    exact witness_onsite_upper eps (ref n).1 (fun i => (ref n).2 i-19) (u n) (v n) he he₁ hR hRsmall
      (href.matter n) hu hv (fun i => by
        change ‖(ref n).2 i-19+((live n).2 i-(ref n).2 i)‖ ≤ _
        rw [show (ref n).2 i-19+((live n).2 i-(ref n).2 i) = (live n).2 i-19 by ring]
        exact hweak n hn i)
  refine ⟨a,ha,href,hp₀,?_,hweak⟩
  intro n hn
  obtain ⟨hu,_,hbU,hbV⟩ := hOld n (by omega)
  obtain ⟨_,_,hbUN,hbVN⟩ := hOld (n+1) (by omega)
  have hLink := hstate n hn
  obtain ⟨hψ,hψLe⟩ := witness_link_upper h z (u n) (u (n+1)) hh hR.le hbU.1 hbUN.1 hbU.2 hbUN.2
    hLink.matterIncrement
  obtain ⟨hχ,hχLe⟩ := witness_link_upper h 1 (v n) (v (n+1)) hh hR.le hbV.1 hbVN.1 hbV.2 hbVN.2
    (by simpa only [one_mul] using hLink.regulatorIncrement)
  obtain ⟨hq,hqLe⟩ := witness_charge_upper h eps z u n hh he he₁ hGap hu hLink.matterIncrement
  obtain ⟨ho₀,ho₀Le⟩ := hOn n (by omega)
  obtain ⟨ho₁,ho₁Le⟩ := hOn (n+1) (by omega)
  refine ⟨hLink,⟨hψ,hχ,ho₀,ho₁,hq⟩,?_⟩
  change (∑' i, linkEnergy infiniteC19 h z (u n) (u (n+1)) i) +
      (∑' i, linkEnergy infiniteC19 h 1 (v n) (v (n+1)) i) +
      4*eps^2*(∑' i, carrierDensity u z n i) +
      (∑' i, onsiteCompensator live ref n i) + (∑' i, onsiteCompensator live ref (n+1) i) ≤ _
  linarith only [hψLe,hχLe,hqLe,ho₀Le,ho₁Le]

end
end C19SchrodingerPoisson
