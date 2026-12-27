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
