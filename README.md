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

These are consistency and conditional mode results. They do **not** yet prove
that a freely evolved, localized native Ψ–χ history converges to a coupled
Schrödinger–Poisson solution over slow time. In particular, a bound uniform
over the regulator's zero and arbitrarily small spatial frequencies, with
well-prepared initial data and the coupled matter feedback, is still needed.
The prepared infinite-lattice comparison has Ψ decaying to zero far away;
it does not model an occupied CMB-like ambient state.
The separately proved gravity point-source preparation is used only as a
Green-function comparison; it is not identified with the evolving matter
packet.

Run `python -X utf8 verify.py` to compile every owner module and audit its
axioms. See [DERIVATION.md](DERIVATION.md) for the scaling and
[RED_TEAM.md](RED_TEAM.md) for the open acceptance gate.
