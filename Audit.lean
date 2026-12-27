import LeanSchrodingerPoissonDerivation

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanSchrodingerPoissonDerivation mod then
      logInfo m!"SCHRODINGER_POISSON_AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "SCHRODINGER_POISSON_ENVIRONMENT_AUDIT_PASS"

#check C19Core.CoarseGraining.polarized_centered_step
#check SchrodingerFormal.schrodinger_remainder_bound
#check LeanEinstein.c19_slice_kernel_fundamental
#check LeanEinstein.c19_slice_kernel_asymptotic
#check LeanEinstein.c19_radial_symbol_from_native
#check LeanDirac.cubic_character_neighbor
#check LeanGauge.Matter.cross

#print axioms C19SchrodingerPoisson.defects_from_native_step
#print axioms C19SchrodingerPoisson.joint_residual_bounds
#print axioms C19SchrodingerPoisson.periodic_poisson_zero_source
#print axioms C19SchrodingerPoisson.regulator_mode_slow_time
#print axioms C19SchrodingerPoisson.finite_source_poisson
#print axioms C19SchrodingerPoisson.matter_sourced_finite_poisson
#print axioms C19SchrodingerPoisson.scaled_matter_source_poisson
#print axioms C19SchrodingerPoisson.infinite_defects_from_native_step
#print axioms C19SchrodingerPoisson.infinite_history_eq
#print axioms C19SchrodingerPoisson.infinite_carrier_covariance
#print axioms C19SchrodingerPoisson.live_error_updates
#print axioms C19SchrodingerPoisson.polarized_matter_supported
#print axioms C19SchrodingerPoisson.live_regulator_poisson_remainder
#print axioms C19SchrodingerPoisson.inverse_radius_square_integrable
#print axioms C19SchrodingerPoisson.stencil_synthesize
#print axioms C19SchrodingerPoisson.live_joint_spectral_slow_time
#print axioms C19SchrodingerPoisson.regulator_synthesis_adiabatic
#print axioms C19SchrodingerPoisson.poisson_prepared_regulator_adiabatic
#print axioms C19SchrodingerPoisson.live_weak_charge_step
#print axioms C19SchrodingerPoisson.live_total_link_charge
#print axioms C19SchrodingerPoisson.live_carrier_source_total
#print axioms C19SchrodingerPoisson.charge_potential_variation_bound
#print axioms C19SchrodingerPoisson.regulator_source_correction_bound
#print axioms C19SchrodingerPoisson.live_charge_poisson_remainder
#print axioms C19SchrodingerPoisson.live_carrier_variation_bound
#print axioms C19SchrodingerPoisson.live_density_error_of_force_variation
#print axioms C19SchrodingerPoisson.infrared_envelope_tends_to_zero
#print axioms C19SchrodingerPoisson.poisson_prepared_regulator_integrable_source
#print axioms C19SchrodingerPoisson.total_pair_flux_zero
#print axioms C19SchrodingerPoisson.rotating_test_centered_alignment
#print axioms C19SchrodingerPoisson.live_coupled_link_energy_balance
#print axioms C19SchrodingerPoisson.native_modal_link_energy_coercive
#print axioms C19SchrodingerPoisson.matter_source_interaction_split
#print axioms C19SchrodingerPoisson.leading_reciprocal_centered_work
#print axioms C19SchrodingerPoisson.box_sobolev_sixth
#print axioms C19SchrodingerPoisson.native_sobolev_sixth
#print axioms C19SchrodingerPoisson.live_quiet_far_field
#print axioms C19SchrodingerPoisson.native_relative_onsite_absorption
#print axioms C19SchrodingerPoisson.live_reference_segment_work
#print axioms C19SchrodingerPoisson.native_source_difference_area_split
#print axioms C19SchrodingerPoisson.reciprocal_area_force_from_energy
#print axioms C19SchrodingerPoisson.reciprocal_area_work_slow_time
#print axioms C19SchrodingerPoisson.leading_cubic_work_slow_time
#print axioms C19SchrodingerPoisson.live_midpoint_error
#print axioms C19SchrodingerPoisson.aligned_midpoint_error_norm
#print axioms C19SchrodingerPoisson.carrier_density_coercive
#print axioms C19SchrodingerPoisson.live_total_relative_charge_step
#print axioms C19SchrodingerPoisson.phase_aligned_onsite_work
#print axioms C19SchrodingerPoisson.compensated_live_onsite_balance
#print axioms C19SchrodingerPoisson.physical_link_charge_coercive
#print axioms C19SchrodingerPoisson.coupled_relative_energy_coercive
#print axioms C19SchrodingerPoisson.leading_matter_force_centering
#print axioms C19SchrodingerPoisson.leading_regulator_force_centering
#print axioms C19SchrodingerPoisson.onsite_cubic_spatial_bounds
#print axioms C19SchrodingerPoisson.flat_well_force_difference
#print axioms C19SchrodingerPoisson.live_relative_energy_init
#print axioms C19SchrodingerPoisson.poisson_preparation_alone_allows_carrier_mismatch
#print axioms C19SchrodingerPoisson.poisson_preparation_carrier_matched
#print axioms C19SchrodingerPoisson.slow_time_energy_bootstrap
#print axioms C19SchrodingerPoisson.live_total_compensated_work
#print axioms C19SchrodingerPoisson.poisson_prepared_from_feedback_budget
