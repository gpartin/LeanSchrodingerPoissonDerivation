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

**The nonlinear convergence proof remains open.** The continuation theorem
reduces the task to a local feedback budget on an admissible link. That
budget still has to be derived for a nontrivial, well-prepared localized
solution and a regular Schrödinger–Poisson reference.
The prepared infinite-lattice comparison has Ψ decaying to zero far away;
it does not model an occupied CMB-like ambient state.
The separately proved gravity point-source preparation is used only as a
Green-function comparison; it is not identified with the evolving matter
packet.

Run `python -X utf8 verify.py` to compile every owner module and audit its
axioms. See [DERIVATION.md](DERIVATION.md) for the scaling and
[RED_TEAM.md](RED_TEAM.md) for the open acceptance gate.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
