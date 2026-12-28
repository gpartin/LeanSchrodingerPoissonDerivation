# Schrödinger–Poisson derivation

The target is the weak, slowly varying, single-polarization sector of the
v40.5 C19 action with transverse matter and an axial regulator. Write the
matter amplitude as e A and the axial regulator as 19 + e Phi, with
e = epsilon squared and slow time T = e t. The reference Phi is real.
The exact axial regulator evolves as a complex field. A reference with real
Phi therefore still needs an estimate for the complex error.

## Source discovery and reuse

- C19Workspace local new-project preflight and its refreshed public snapshot
  identify the providers and neighboring results. The closest C19Core exact
  step is C19Core.CoarseGraining.polarized_centered_step at
  c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7. Import it for both live rows.
  Reuse the C19 spatial Taylor, second moment, and centered time estimates
  from the same pin.
- At 27c3d0b032cb0b7c6a372ef8279217545df042cf,
  SchrodingerFormal.schrodinger_remainder_bound controls the positive
  mass-shell correction. Check its kinetic coefficient against the action
  reduction and use it on the free comparison mode. Its hypothesis is a
  scalar free shell.
- At 30d1f8021e5a92440edffeafe0f12152df7ef09a,
  LeanEinstein.Stage2.measuredWeakSourceResponse gives an independently
  constructed far-field readout. Import its Green comparison theorem
  LeanEinstein.c19_slice_kernel_uniform_error where exact. Gravity's
  preparation uses a specified body. Its source is not the envelope density
  of the Schrödinger preparation. The consumer must compile both provider
  applications against the selected Core and Mathlib revisions.

## Required proof

1. Derive exact residual identities from one centered update. Retain both
   reciprocal area forces, the direct spring, and the radial well.
2. Bound both residuals after scaling by the first nonvanishing power. Use the
   exact discrete carrier so time discretization does not leave a spurious
   rest-mass residual.
3. Check the periodic zero mode, the independent complex regulator wave, and
   the second matter frequency branch. A fixed-native-time stability estimate
   alone does not certify convergence on the e-inverse time interval.
4. Establish or delimit slow-time convergence on a single native history.
   Document the weakest preparation and stability hypotheses actually proved.

## Full-spectrum stability on the native history

The time step is `h`. The slow coordinate and time are `X = ε i` and
`T = ε² n h` in native lattice units. This is a mathematical envelope
comparison. An operational clock and ruler calibration is a separate step.

`Spectrum.lean` uses the gravity symbol at the pinned revision and the
definitionally equal native C19 symbol. Positive face bonds bound
`‖k‖ / π` by the square root of the symbol for all momenta in the fundamental
cube. After rescaling, the modal denominator is controlled by `1/‖k‖`.
`Synthesis.lean` uses C19Core's exact plane-wave neighbor relation and proves
that Fourier synthesis intertwines the infinite native stencil with this
multiplier. No positive low-frequency cutoff is used. The singleton at zero
has zero volume in the infinite-lattice Fourier integral.

`NativeErrors.lean` subtracts an arbitrary reference from one exact
native history. Each resulting row has its free stencil plus the
full nonlinear force difference and the signed comparison defect.
`SlowHistory.lean` identifies the position errors with the synthesis
of the corresponding driven modes. It requires only source information
from the stated observation interval and matched first two layers.
With a fixed integrable envelope for the matter forcing of size
`h² ε⁴ (ε² + h²)` and an inverse-radius integrable envelope for the
regulator forcing of size `h² ε⁶`, the scaled errors tend to zero
uniformly over the sites and finite slow-time interval as `h, ε → 0`.
Both roots of the massive recurrence contribute to the estimate.

`Adiabatic.lean` derives a second frequency denominator from
summation by parts in time. The stronger χ estimate requires the
sum of endpoint norms and the total input variation to be at most
`h² ε⁶` times an inverse-radius-squared integrable envelope.
In three dimensions this pole is integrable on every bounded frequency
cube. A global envelope must also handle the higher-frequency tail.

The exact Poisson subtraction uses the actual matter profile at
each native layer. Two finitely supported initial Ψ layers imply
finite Ψ support at any finite update, even with a noncompact χ
field. The resulting χ remainder is driven by the full native
source correction and the second time difference of the potential
computed from that same Ψ history. Neither that time variation nor
the closed nonlinear matter feedback estimate is proved by the
linear frequency bounds.

The two-frequency treatment was informed by the related continuum limit
of [Bechouche, Mauser, and Selberg](https://arxiv.org/abs/math/0202201).
The treatment of rapidly oscillating wave errors and prepared data was
informed by the related [Zakharov analysis of Bao and Su](https://doi.org/10.1137/16M1078112).
Those equations have different source terms. The proof here uses the
discrete C19 symbol and the native source identity above.

## Live charge transport and nonlinear forcing

At each site, the temporal link charge is the imaginary pairing of Ψ
at two consecutive layers. Its difference is the sum of the directed
currents of the live area field χΨ. Integrating against a test puts one
difference on the test by pairing reverse bonds. Compact initial Ψ is
enough to make every such sum finite at each layer. The unweighted
sum is exactly constant for the whole freely evolving history.

Divide the link charge by the imaginary part of the exact rest carrier
to compare it with the one-layer intensity. The difference is an
explicit term involving the change in Ψ after removing the carrier.
The charge-generated Poisson field has constant total source. Its
second time difference pairs a Green-kernel bond difference with
the difference of successive currents. The common carrier cancels
from that difference. Both live Ψ and live χ enter the remaining
area increment. The regulator equation relative to the charge potential
retains its original well and all reciprocal forces, along with the
exact difference between link charge and one-layer intensity.

The carrier mismatch satisfies a first-order native recurrence. After
removing the rest phase from the input, summation by parts bounds this
mismatch by its launch value and the endpoint norms and variation of
the actual force. For `0 < h ≤ 1/16` the rotation denominator is at
least `30h`. Launch mismatch of order `h ε⁴`, matter amplitude of
order `ε²`, and a rotating force endpoint-plus-variation bound of
order `h² ε⁴` imply a density source error of order `ε⁶`.
The variation estimate for an actual localized history is still required.

`regulator_source_correction_bound` separately bounds the pointwise
non-Poisson χ force by order `ε⁶` under bounds on the live Ψ amplitude,
the complex χ deviation, and the C19 stencil of χΨ. The bound keeps
the radial well and reciprocal area term. The remaining proof has to
derive these bounds in a spatial norm that also controls their Fourier
envelope over the entire interval.

The regulator propagation estimate now takes the better of the
gap-free finite-time bound and the nonzero-frequency estimate.
Dominated convergence on the full three-dimensional frequency cube
gives a uniform remainder bound tending to zero for a fixed
integrable input envelope of size `h² ε⁶`. This allows an
inverse-square low-frequency pole on bounded frequency regions.
The remaining dynamical proof must produce that envelope and bound
the carrier force variation from the live initial-value problem.

## Carrier-adjusted work of the coupled error

`live_coupled_link_energy_balance` uses the exact massive rest carrier
for Ψ and the unit carrier for χ. Its energy uses the squared time
increment after removing the carrier and a pairing of spatial bond
differences from adjacent layers. The change in this energy equals the
two C19 boundary fluxes plus the work of the actual Ψ and χ error inputs.
Each work direction is a sum of adjacent carrier-adjusted increments.
Reverse directed bonds cancel globally when the bond flux is summable.
For `h ≤ 1/32`, the free modal energy controls both the adjusted increment
and the spatial energy uniformly on the native frequency cube.

Writing `b = χ − 19`, the leading matter source is
`−38 Re(b) Ψ` and the leading regulator source is `−19 |Ψ|²`. The
exact matter and regulator splits retain every higher-order and bond term.
For reference values `a,b` and errors `u,v`, the relative leading onsite
potential is `19[(Re(b) + Re(v))|u|² + 2 Re(v) Re(conj(a)u)]`.
Its symmetric finite increment pairs the increments of `u,v` with
minus the corresponding leading force differences, plus two terms from
reference variation and an explicit cubic term in the increments.
Aligning both Ψ endpoints to the middle layer bounds the resulting
work-direction discrepancy by `19h` times the sum of their adjusted
increments. Matching the force evaluated at the segment center to the
force at the native middle layer still requires a bound. A closed slow-time estimate
also needs coercivity of the complete relative energy on localized
initial data and control of the remaining nonlinear work.

## Spatial control and accumulated reference work

The three positive C19 face directions give a box-size-independent
discrete Sobolev estimate. A field that tends to zero at infinity and
has finite directed C19 bond energy has a finite sixth-power sum bounded
by 512 times the cube of that energy. The proof cuts off small
amplitudes and then removes the cutoff, which allows a regulator tail
with finite bond energy and divergent squared-amplitude sum.
`live_quiet_far_field` derives `Ψ → 0` and `χ → 19` at each finite
native layer from those limits on the initial two layers.

The leading relative onsite work contains products with spatial
exponents 3 for the reference matter, 2 for the matter error, and 6 for
the regulator error. The native bond energy supplies the last factor.
`native_relative_onsite_absorption` specifies a smallness range where
the leading potential is dominated by the scaled matter norm and χ
bond energy. `live_reference_segment_work` bounds the sum of both
absolute reference-variation terms on the actual phase-aligned
symmetric segments of one freely evolving history. If the matter
error has squared-amplitude norm bounded by `(K/ε)²` and the regulator
error has bond energy bounded by `K²` on those segments, then the
accumulated reference work is at most `T (19 B + 152 A) K²`, where
`T ≥ N h ε²`, the reference χ half change has supremum at most
`h ε⁴ B`, and the reference Ψ half change has ℓ³ norm at most
`h ε³ A`. These are spatial caps on the stated interval. The remaining
work estimate must derive the caps for the live errors from the initial
layers. The next section bounds the cubic increment and bond terms under
those caps and identifies the remaining force-centering estimate.

## Exterior-area work, cubic onsite work and relative charge

For reference matter `p`, reference regulator `19 + b` and errors
`u,v`, the full live area difference is
`19u + bu + pv + uv`. The free matter stencil already accounts for
the contribution of `19u` with a uniform regulator. The native force
split retains the remaining differences in both rows, including `uv`.
Under the stated weak-field profile caps, the exterior-area force
differences have ℓ² norms bounded by `22 P K` and `7 P K`, where
`P` bounds the weak reference fields and specified reference derivatives
and `K` controls the errors. Directed bond energy and decay supply the
error amplitude and gradient bounds. Relative site norms need no
square summability of χ. If `P = ε² M` and each work direction has
ℓ² norm at most `2hK`, the accumulated absolute area work is at most
`58 M T K²` for `N h ε² ≤ T`.

The cubic term in the centered onsite identity has total absolute work
at most `h² T (19 B + 19 + 38 A) K²` under the stated increment caps
and `K ≤ ε² ≤ 1`. The difference between the symmetric phase-aligned
center and the exact native layer has an explicit formula in terms of
the backward adjusted increment and the full input of that row.
The phase-normalized relative matter charge controls the matter
squared-amplitude norm up to the squared adjusted increment divided by
the squared imaginary part of the carrier. Its exact change receives
the matter error input, and the free C19 flux cancels globally when it
is summable. A common real onsite potential contributes zero at leading
order to that charge. The remaining leading charge source is the
regulator error times the reference matter.

## Continuation from two prepared layers

The combined relative energy `Eₙ` adds the two centered link energies,
`4 ε²` times the phase-normalized relative matter charge, and the leading
relative onsite potential at both endpoints. For `0 < h ≤ 1/32`,
`Re z ≥ 1/2`, `|Im z| ≥ 4h` and the stated weak-field spatial caps,
`coupled_relative_energy_coercive` controls both adjusted velocities,
both bond energies and `ε²` times the matter squared norm. The argument
uses the spatial bond energy and decay for the regulator. `E₀ = 0` when
the reference matches both Poisson-prepared layers.

`live_total_compensated_work` computes `Eₙ₊₁ − Eₙ` directly from the
native history. All three summable directed fluxes cancel. Both
leading reciprocal forces are accounted for through the onsite
potential, with explicit terms for reference variation, phase
alignment, force centering, the centered cubic increment and the
relative charge input. The pointwise force-centering inequalities
express the cost using the actual midpoint offsets. The separate
`onsite_cubic_spatial_bounds` controls the cubic matter and mixed
regulator onsite force differences by `11 P² U + 3 P A K` and
`6 P² U + P A K` in ℓ², respectively. Here `P` bounds the pointwise
amplitudes, `U` the matter error in ℓ², `A` reference matter in ℓ³,
and `K` the regulator error in ℓ⁶. `flat_well_force_difference`
also proves fourth-order pointwise suppression in the χ density offset.

Let `δ = h ε²`. `poisson_prepared_from_feedback_budget` propagates
the cap `Eₙ ≤ R` for all `n δ ≤ T` once the local remaining work
and scaled charge input are bounded by `c δ (Eₙ + Eₙ₊₁) + δ f`
whenever `Eₙ ≤ R`. For `c δ ≤ 1/2` and `2 f T exp(4cT) ≤ R`,
the theorem yields `Eₙ ≤ 2 f (n δ) exp(4c n δ)`. The local estimate
may contain the next energy because the scalar proof absorbs its
coefficient. The two reference layers must match the actual preparation.
Poisson initialization uses only density, so matching the carrier phase
is a separate preparation condition.

The local estimate below supplies the work budget when its explicit
norm hypotheses hold. The continuation theorem requires that budget on
each link reached from the prepared data within the admissible range.

## Spatial summation and a slow-time step estimate

`pair_flux_summable_of_bonds` derives absolute summability of a directed
flux from the square-summable work direction and square-summable C19
bond differences. Neighbor reversal then cancels the signed flux.
`stencil_work_sbp_of_bonds` gives the resulting infinite-lattice
summation-by-parts identity. `live_compensated_work_sbp` applies this
argument to both work directions and the relative matter charge.
The regulator displacement can have finite bond energy and an infinite
square sum.

For the flat well the pointwise force difference is bounded by
`20 P² (|b|² + |v|²) |v|` when both deviations are at most `P ≤ 1`.
Here `b` is reference χ minus 19 and `v` is the live χ error.
The two squared factors are in ℓ³ by the ℓ⁶ estimate. Pair their
product with the χ error in ℓ⁶ to obtain an ℓ² force bound.
`live_middle_force_from_bonds` combines it with the cubic onsite and
reciprocal exterior-area estimates of both force rows. Each normalized
reference defect enters with coefficient one. The midpoint bounds use
the live recurrence, including both nonlinear inputs and the C19 bond
terms. The increment estimate also bounds the outgoing velocities
from the incoming velocities and those exact inputs.

`slow_step_feedback_bound` combines spatial work and the staggered
charge input. On a step with the stated spatial, timing and force
norms it bounds the total absolute work by
`(4 M + 38 L + 76 B + 190 A + 38 + R) h ε² K² + 5 h K D`.
`K` is the error-size budget, `D` bounds the normalized defect
contribution, and the other constants bound the individual profiles
and forces at their indicated scales. In the charge term the common
leading real onsite force cancels exactly. The signed energy estimate
then follows from the spatial summation-by-parts identity.

## Incoming energy and conservative reference defects

`incoming_energy_controls_middle` starts with the energy cap `K²`
on the incoming admissible link. Coercivity bounds the two incoming
adjusted increments by `2 h K`. Carrying those increments across the
link bounds the middle matter norm by `2 K/ε` and both middle bond
energies by `(5 K)²`. Discrete Sobolev gives middle ℓ⁶ bounds `15 K`.
`live_outgoing_from_reference` uses those bounds in the exact Ψ–χ
forces and then in the native update. It gives the next two adjusted
increments and a pointwise bound on the next χ error using only the
incoming link and the stated reference spatial and defect budgets.
The bound does not require a post-update smallness hypothesis.

The static C19 Green function has finite Dirichlet energy. A compact
monotone truncation of its values is a finite-support test in its
native source equation. Summation by parts makes the bond work
nonnegative, bounded by `12 |G(0)|`. Taking the truncation threshold
to zero on each finite bond set proves this bound for the exact
infinite-lattice kernel. Each translated difference is consequently
in ℓ² by face steps and translation invariance.

For three reference source layers of equal total charge, their centered
second difference `r` has zero sum. In its potential each Green term
may therefore be replaced by `G(i−j)−G(i)`. The centered χ tail has
ℓ² bound `Σⱼ |−(19/12) rⱼ| Dⱼ`, where `Dⱼ` bounds the shifted Green
difference. The native phase-charge theorem supplies this cancellation
for the actual staggered conserved charge. The normalized χ reference
defect adds the source-to-layer density difference with coefficient
19 and the full higher-order native force. Those two contributions
have separate spatial bounds. All comparison profiles leave the live
action and live χ update unchanged.

## Nonzero reference and admissible links on a finite window

`pointCarrierReference` uses one nonzero matter amplitude at the origin,
advanced by the exact unit carrier phase. Its density is constant in time
and generates the exact infinite-lattice C19 Poisson tail. Thus its centered
tail difference and its density mismatch vanish. `point_reference_uniform`
bounds the remaining native χ force contribution, the native Ψ defect,
and the spatial reference norms at every layer. A single positive amplitude
meets any prescribed positive reference budget up to one.

`pointCarrierLive` uses the first two reference layers as initial data.
Thereafter both fields evolve by the exact v40.5 centered update. For a
window of `N` transitions and an error budget `0 < R ≤ ε²/30000`,
`point_reference_finite_window` chooses the reference tolerance `R/G^N`
with `G = 10 (3001 + 200/ε)`. One application of the native force bound,
bond propagation and Sobolev carries an incoming link of size `K` to one
of size `G K`. Induction certifies the adjusted increments, spatial norms
and bond energies for every link in the window, with live χ within
`ε²/608` of 19 at all sites on all covered layers.
`point_reference_finite_window_energy` also establishes summability of the
compensated energy and bounds it by `80 R²` on the same links, including
the phase-charge and both endpoint onsite contributions. For example, the
exact carrier at `h = 1/100` with `ε = 1` and `R = 1/30000` satisfies the
theorem's scalar hypotheses for arbitrary `N`.

The witness uses a polarized sector and a quiet far field. Its guaranteed
initial amplitude decreases geometrically with the length of the window.
The standing construction below treats the intended matter scaling
`Ψ ∼ ε²` and derives uniform stability from spatial reference estimates.

## A nonvanishing standing reference

The positive, localized stationary Choquard solution supplies a continuum candidate for
the nonvanishing limit. In three dimensions take the positive radial
solution `Q` with `−ΔQ+Q=V Q` and `−ΔV=Q²`, where
`V=(4π|·|)⁻¹*Q²`. Existence and qualitative properties of this solution
are published by [Moroz and Van Schaftingen](https://doi.org/10.1016/j.jfa.2013.04.007).
The published theorem motivates the continuum target. The owner proof below
constructs a regular positive decaying radial solution in shooting coordinates.
The conversion of that solution to the sampled three-dimensional continuum
profile remains a separate check.

Choose a fixed dilation `d>0`. Use `A(X)=(6√2/19)d² Q(dX)`,
`Φ(X)=−(6/19)d² V(dX)` and slow frequency `λ=−(6/19)d²`.
`choquard_standing_coefficients` verifies the coefficients in
`12ΔA−38ΦA+38λA=0` and `12ΔΦ−19|A|²=0` from the Choquard identities
and the spatial chain rule. The lattice reference samples these profiles
at `X=ε i`. Start Ψ at `ε² A(ε i)` and χ at `19+ε² Φ(ε i)`. The second
reference layer rotates Ψ by the exact centered root with squared
frequency `361+38ε² λ`. The freestanding reference has constant density.
Its scaled Ψ magnitude at the origin is `A(0)>0` at every layer and every
resolution. The dilation is fixed before taking the limit.

`standing_normalized_defects` and `standing_spatial_defect_split` reduce
both native defects to stationary spatial defects. The exact matter root
removes the discrete temporal truncation of the standing carrier. The
remaining matter defect is the spatial Taylor error and the higher
native force, and the remaining regulator defect is its Poisson stencil
error and higher native force. An order `ε⁶` pointwise defect with the
stated integrable spatial decay gives an order `ε^(9/2)` square-sum norm.
`normalized_defect_l2_of_decay` proves the dimensional factor on the
whole lattice. `slow_outgoing_admissible` controls the next live link
from the incoming spatial bounds with a resolution-independent constant.
For link-size bounds of order `ε^(5/2)`, `uniform_slow_readout_of_links`
gives scaled uniform errors of order `√ε` for both evolved fields.

`standing_live_work` derives the compensated energy increment from the
incoming link and the exact outgoing update with both fields live.
`standing_live_slow_window` inducts from exact agreement on the two initial
layers. The admissible link budget grows as `K exp(rate · T)`. The rate is
independent of `ε`, `h` and the number of layers. At `K = O(ε^(5/2))`
this stays inside the weak-field allowance of order `ε²` for every fixed
finite slow horizon once the mesh is fine enough. The proof assumes
reference bounds and derives the live error bounds at every layer.
`standing_live_scaled_rate` combines the induction and readout. With
`ε = δ²` it bounds both scaled field errors uniformly by
`15 C exp(rate · T) δ` for `n h ε² ≤ T`, with `C` fixed by the reference
estimates.

The unconditional standing result uses the three-dimensional profile
and the weighted derivative and defect certificates described below.
The radial Newton potential
formula `V(r) = r⁻¹ ∫₀ʳ s² Q(s)² ds + ∫ᵣ∞ s Q(s)² ds` and the radial
elliptic equation for `Q` give a route to the far-field derivative bounds.
For the sampled profile, Ψ's `ℓ³` and `ℓ²` scales are `ε` and `√ε`, the
first differences of Ψ and χ have `ℓ³` scale `ε²`, and the χ tail has
`ℓ⁶` scale `ε^(3/2)`. A small fixed dilation reduces the scaled matter
`ℓ³` coefficient in proportion to `d` and the scaled χ supremum in
proportion to `d²`. The lattice summation proof applies directly to
polynomial radial bounds and uses all sites of the infinite lattice.
In particular χ deviation needs only Coulomb decay for its `ℓ⁶` bound.
The Lean stability proof uses no ground-state existence axiom.

The radial origin series follows the shooting normalization of Choquard,
Stubbe and Vuffray. In the squared radial coordinate `s=r²`, the
differential operator is `4s d²/ds² + 6 d/ds`. Starting at `(a,0)`,
the coupled coefficients at order `n+1` have denominator
`(n+1)(4n+6)`. Lean gives both series a common positive convergence
radius and differentiates them term by term. The selection below chooses the central amplitude from this family.
[Radial shooting construction](https://arxiv.org/abs/0712.3103)

For continuation, `choquardLogOrigin` uses the state `(r,u,r u',w,r w')`
at logarithmic radius `t=log r`. Lean verifies that this exact germ
satisfies the polynomial log-radius equation and matches its local
flow. The launch data vary continuously with the central amplitude.
Uniqueness on a connected interval excludes a double zero of any
nonzero shot. Local solutions glue into one maximal shot, and a
compact sequence of states approaching a finite time suffices to
continue that same shot through that time. The radius component equals
`exp t`, and every reachable outer radius gives a regular radial
segment of the same shot with the analytic origin data.

The radial integral identities give an increasing potential and bounds
on the radial fluxes. The auxiliary function `u+w-1` stays on its
initial side while the matter profile is nonnegative. If `u(0)<1`, the
matter cannot stay nonnegative with positive endpoints over a full
comparison interval of length `π/√(1-u(0))` at positive radius.
If `u(0)≥500` and the shot stays nonnegative and decreasing up to
`√(6/u(0))`, its matter flux at that radius is strictly positive.
The constant 500 is a sufficient comparison bound in the normalized
equations.

Lean proves a first zero with negative matter slope for amplitudes
below one and a first turn with positive matter for amplitudes at least
500. At a turn reached from the decreasing region, the potential exceeds
one, so the slope crosses strictly. A bounded shot still positive and
decreasing can be continued at any finite endpoint.
Joint continuous dependence on the initial state and time stabilizes
the signs on a compact interval up to a strict exit. Near the origin,
uniform power-series estimates supply the same signs for the entire
missing initial segment. These facts make the two exit classes disjoint,
open and nonempty. Connectedness of the amplitude interval selects a
single shot outside both classes.

`choquard_exists_positive_radial_decay` gives this shot on every
positive radius with positive, decreasing matter amplitude tending to
zero. `choquard_global_eventual_potential_gap` proves that its normalized
potential eventually stays strictly above one.
`choquard_global_exponential_tail` applies that gap to the equation for
`r u(r)`. `choquard_global_coulomb_bound` uses the resulting exponential
density bound to control the enclosed radial mass and obtain a finite
potential limit `W>1`, with `0 ≤ W-w(r) ≤ C/r` in the exterior.
`choquard_exists_localized_radial_profile` puts both estimates and the
radial equations on a single shot whose value at the origin is positive.

For the continuum target, let `μ=W-1` and `s=r/√μ`. The normalization
to verify is `Q(r)=u(s)/μ` and `V(r)=(W-w(s))/μ`. The exterior bounds
give the required amplitude decay after this rescaling. The verified
standing witness equivalently keeps the shooting coordinate and uses
the corresponding frequency shift involving `W-1`.

`choquard_radial_sample_budgets` uses the selected shot in the physical
Euclidean radius and passes its envelopes to the whole-lattice norm
theorems. With fixed dilation `b²>0` and `ε=t²`, the sample radius
at site `i` is `(bt)²‖i‖₂`. The matter sample is
`(6√2/19)(bt)⁴ u((bt)²‖i‖₂)` and the regulator shift is
`−(6/19)(bt)⁴ [W−w((bt)²‖i‖₂)]`. This parameterizes the same continuum
coefficient choice directly in shooting coordinates. The norm proof
gives one dilation for the matter `ℓ²` and `ℓ³` limits, the regulator
`ℓ⁶` limit, the pointwise thresholds and the quiet far-field conditions.
The scaled matter amplitude at the origin is
`(6√2/19)b⁴ a>0`, independent of the mesh. The site radius is Euclidean,
with the taxicab distance used in the estimates only.

The even origin series gives smoothness in squared radius across the
origin. Differentiating the exact radial equations supplies exterior
weights through fourth order. The squared-radius line formulas
transfer them to the first bond differences and the fourth-order
C19 Taylor bounds. The same estimates apply to the regulator–matter
product in the exterior-area interaction.

`standing_samples_of_weighted_profile` uses those bounds and the exact
nonlinear remainder formulas to certify both normalized defects.
`weighted_standing_reference_ready` selects one positive dilation for
the norm, bond and area-stencil bounds and uses the same samples for
both defects of order `ε^(9/2)` in the lattice square-sum norm.

`choquard_live_slow_time_convergence` applies the existing energy
induction on every fixed interval `n h ε² ≤ T`, with `h ≤ ε` and
`h ≤ 1/32`. For both live fields the error after division by `ε²`
is uniformly `O(√ε)` against the centered standing reference.
The theorem also compares the demodulated matter with the continuum
standing phase. `standing_uniform_error_tends_to_zero` proves that
the combined native tracking and phase bound vanishes. The reference
chosen by the radial theorem retains its nonzero scaled central
amplitude throughout refinement.

The derivation uses lattice coordinates and slow native time. Operational
clock and ruler identification is a separate question.

For the phase comparison let `e=ε²`, `k=361+38eλ`, and write `w` and `z`
for the exact roots at `k` and `361`. The imaginary part of `w−z` is
`−h(m(h,k)−m(h,361))`, where `m(h,k)=√(k(1−h² k/4))`. The divided
difference is

```text
(m(h,k)−m(h,361))/e
  = 38λ (1−h²(k+361)/4)/(m(h,k)+m(h,361)).
```

The real part of `w−z` is `−h²(k−361)/2`. Hence
`(conj(z)w−1)/(h e) → −iλ` as `ε,h→0`. Telescoping the difference of
the two unit powers bounds the phase comparison at any `n h e ≤ T` by
`T |conj(z)w−exp(−iλ h e)|/(h e)`, which tends to zero. Lean verifies the
continuous divided difference in `standing_phase_slope_tendsto` and the
uniform comparison, including the exponential remainder, in
`standing_exact_phase_error`.
