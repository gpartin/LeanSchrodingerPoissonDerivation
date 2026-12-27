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

To close nonlinear convergence, prove the local budget from the exact
equations on an admissible link and a regular localized comparison.
This requires summability and compatible quantitative control of the
segment offsets, the summed flat-well work and remaining charge terms, and the
comparison defects in the same estimate. The theorem does not assume a
bound on all future links.
