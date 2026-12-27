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
