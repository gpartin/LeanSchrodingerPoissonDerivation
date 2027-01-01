# LeanSchrodingerPoissonDerivation

Lean research on the Schrödinger–Poisson scaling of the pinned C19 native
Ψ–χ action. The substrate equations and C19 stencil are unchanged.

## Verified scope

- `defects_from_native_step` and `infinite_defects_from_native_step` identify
  **both** trial residuals with the same complete, live two-field centered
  update.
- `joint_residual_bounds` bounds the matter and regulator residuals under
  explicit slow-profile Taylor and time-sampling hypotheses. The exact
  discrete rest carrier removes the leading centered-time error.
- `matter_sourced_finite_poisson` constructs the static infinite-lattice
  leading Poisson potential from the **same** finite-support matter amplitude.
- `scaled_matter_source_poisson` checks the extra ε² normalization needed to
  feed that source into the scaled regulator residual.
- `periodic_poisson_zero_source` proves that a periodic, unneutralized,
  positive matter source cannot solve that Poisson equation.
- `regulator_mode_slow_time` controls one resolved, prepared regulator mode
  over a slow-time interval when its root gap and forcing bounds hold.
- `live_joint_spectral_slow_time` bounds both errors for one freely evolving
  native history, using the Fourier norms of the full error inputs over the
  observation interval. Those inputs include the coupled nonlinear force
  differences. With fixed integrable envelopes the scaled errors are
  `O(ε² + h²)` for Ψ and `O(ε)` for χ, uniformly in site and slow time.
- `regulator_synthesis_adiabatic` gives `O(ε²)` for χ under a bound on the
  temporal variation of its input. The spatial majorant is integrable at
  zero in three dimensions.
- `live_regulator_poisson_remainder` cancels the leading density load against
  the instantaneous Green response to the actual native Ψ field. The live χ
  force and the second time difference of that response remain explicit.
  `poisson_prepared_regulator_adiabatic` bounds this remainder by `O(ε²)`
  after scaling, if the remaining input satisfies the temporal-variation
  hypothesis. Only the two initial χ layers are prepared from the response.
- `live_total_link_charge` proves exact conservation on the infinite
  lattice for compact initial matter and arbitrary live χ.
  `charge_potential_variation_bound` controls the second time difference
  of its Poisson readout by changes of the native bond currents.
- `live_density_error_of_force_variation` gives the `O(ε⁶)` difference
  between the staggered charge source and the one-layer matter density
  under explicit bounds on the prepared mismatch and the variation of the
  exact native carrier force.
- `poisson_prepared_regulator_integrable_source` needs an integrable
  forcing envelope over the whole frequency cube. It permits a local
  inverse-square pole and proves uniform slow-time convergence of the
  regulator remainder under that envelope.
- `live_coupled_link_energy_balance` gives an exact carrier-adjusted
  error-energy balance for both live fields. Its C19 bond flux cancels
  upon summation when it is summable. The free quadratic energy controls
  both carrier-adjusted increments and spatial energy down to zero momentum.
- `leading_reciprocal_centered_work` identifies the potential that accounts
  for the leading onsite work exchanged by Ψ and χ. Its centered increment
  leaves explicit reference variation and a cubic temporal remainder.
- `native_sobolev_sixth` controls the sixth-power sum of a decaying
  complex regulator deviation by its native C19 bond energy. The quiet
  far-field values follow from the two initial layers for every native
  layer by `live_quiet_far_field`.
- `live_reference_segment_work` bounds the accumulated reference
  variation in the leading onsite interaction of one live history over
  the full slow-time interval, under explicit spatial energy caps.
- `reciprocal_area_force_from_energy` and `reciprocal_area_work_slow_time`
  bound both nonlinear exterior-area force differences and their
  accumulated work under spatial energy and adjusted-increment caps.
- `leading_cubic_work_slow_time` bounds the cubic centered onsite term.
  `live_midpoint_error` gives the exact adjustment to the native middle
  layer. `live_total_relative_charge_step` identifies the source of the
  relative matter charge after the summable spatial flux cancels.
- `live_total_compensated_work` combines both native link energies, the
  phase-normalized relative charge and the two leading onsite potentials.
  With summable fluxes, the increment is precisely the remaining work and
  the relative charge input. `coupled_relative_energy_coercive` controls
  both adjusted velocities, both bond energies and the scaled matter norm
  under explicit weak-field hypotheses.
- `onsite_cubic_spatial_bounds` bounds the cubic matter and mixed regulator
  onsite force differences using the matter ℓ² and ℓ³ norms and the
  regulator ℓ⁶ norm. The regulator deviation may have an infinite ℓ² norm.
- `poisson_prepared_from_feedback_budget` starts from two matched
  Poisson-prepared layers and propagates the energy cap over the full
  slow-time interval if the local remaining work and charge input satisfy
  the stated budget while the preceding link is within the cap. The
  initial relative energy is exactly zero. The Poisson preparation fixes
  the initial regulator through the density and leaves the matter carrier
  phase to be specified separately.
- `live_compensated_work_sbp` cancels the signed spatial work fluxes
  using the two bond energies and the square-summable work directions.
  `live_middle_force_from_bonds` controls both force remainders in ℓ²,
  including the flat χ well, without requiring a square-summable χ tail.
- `slow_step_feedback_bound` puts the compensated work and charge input
  at the `h ε²` rate under explicit one-link spatial and temporal norm
  hypotheses. The signed energy increment is bounded via
  `live_energy_step_of_spatial_work`.
- `incoming_energy_controls_middle` turns one incoming energy cap into
  spatial and increment bounds. `live_outgoing_from_reference` derives
  bounds on both outgoing increments and the next χ error from those
  bounds and the reference data, using the exact coupled force.
- `green_finite_dirichlet` proves that the exact C19 Green function has
  square-summable bond differences. `centered_native_charge_tail_bound`
  uses conserved matter charge to cancel the monopole in its centered
  change. `reference_regulator_defect_bound` combines the resulting
  ℓ² estimate with the reference density mismatch and nonlinear force.
- `point_reference_finite_window` constructs one strictly positive
  Poisson-prepared reference and proves uniform reference defect bounds
  and admissible live Ψ–χ links through any prescribed finite window.
  `point_reference_finite_window_energy` bounds the compensated error
  energy on those same links by `80 R²` for error size `R`.
- The standing-reference construction fixes a continuum-scale amplitude
  before refinement. Lean verifies the Choquard coefficient match,
  the exact standing time-defect reduction, the infinite-lattice norm
  conversion for spatial decay, and the full-window live energy bound
  under reference estimates. The ground-state sampling lemmas turn
  polynomial decay into whole-lattice norm bounds. They cover the
  Coulomb tail of χ and separate the weighted stencil error from the
  choice of the continuum state.
- `choquard_exists_localized_radial_profile` constructs a single regular
  shot with positive decreasing matter, an exponential exterior matter
  bound and a finite potential limit with a Coulomb upper bound. Its central
  amplitude is selected using the two open first-exit classes.
  `choquard_radial_sample_budgets` then verifies whole-lattice norm and
  far-field bounds on its samples at one fixed dilation, with a nonzero
  scaled matter amplitude as the mesh goes to zero.

**Standing Schrödinger–Poisson convergence is verified for one nonzero
Choquard profile.** The same profile supplies the weighted C19 derivative
bounds, the complete nonlinear force remainders and both spatial
defects. The full live update starts from the two prepared layers and
converges uniformly over each fixed slow-time interval. The proof also
compares the centered phase directly with the continuum phase.
See `choquard_live_slow_time_convergence` and
`standing_uniform_error_tends_to_zero`.

The same standing profile satisfies the **stationary virial identity**
`2K + W = 0` in native continuum units. Here `K` is the gradient energy
of the matter envelope with coefficient `6/19`, and `W` is half the
integral of the self-consistent potential times the matter density.
`standing_radial_virial` proves both integrals exist and
`choquard_standing_virial` applies the identity to the standing
Choquard witness. The audit instantiates it using the actual witness
returned by `choquard_live_slow_time_convergence`.
See [StationaryVirial.lean](LeanSchrodingerPoissonDerivation/StationaryVirial.lean).

The prepared infinite-lattice comparison has Ψ decaying to zero far away;
it does not model an occupied CMB-like ambient state.
The separately proved gravity point-source preparation is used only as a
Green-function comparison; it is not identified with the evolving matter
packet.

## Research paper

Greg D. Partin (2026), *Standing Schrödinger–Poisson Convergence from a Reciprocal C19 Lattice Action: A nonzero localized continuum profile and joint uniform slow-time tracking in Lean 4*, version 1.0. [Published DOI](https://doi.org/10.5281/zenodo.25719602) | [Concept DOI](https://doi.org/10.5281/zenodo.25719601) | [PDF](paper/SchrodingerPoisson-v1.pdf) | [LaTeX](paper/SchrodingerPoisson-v1.tex) | [Research paper information](paper/README.md).

The standing convergence proof was accepted in [LeanPool PR #1718](https://github.com/LeanPool/lean-pool/pull/1718) and integrated into the [exact verified owner revision](https://github.com/gpartin/LeanSchrodingerPoissonDerivation/tree/c3f32afee05230e9efe7eefd585f81a0fec39e6e). The proof constructs a single nonzero localized weighted standing continuum profile, prepares two native layers, and establishes joint uniform slow-time tracking of both live fields under the stated compatible refinement, with a vanishing phase defect. The positive rescaled central matter norm is not a claim of global pointwise positivity. Arbitrary evolving data, physical calibration, stable particles, general gravity and empirical validation are outside the claim. The manuscript is CC BY-NC-ND 4.0, separate from the MIT Lean source.

Run `python -X utf8 verify.py` to compile every owner module and audit its
axioms. See [DERIVATION.md](DERIVATION.md) for the scaling and
[RED_TEAM.md](RED_TEAM.md) for the closed standing case and the remaining general case.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)

### Independent Coulomb-kernel comparison

The native standing radial profile has the decay and Poisson row that fix its
regulator potential. The independent TauCeti Newtonian kernel is used directly
for the same nonzero native profile, with the factor −19/12 and the boundary
condition at infinity retained. This identifies the Poisson component only; it
is not an independent full coupled Choquard solution theorem or a physical claim.
