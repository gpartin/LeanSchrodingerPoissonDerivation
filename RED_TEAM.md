# Top-down review

The leading equations follow algebraically from the same native action and
centered update. Their local residuals are bounded under stated smoothness
and time-sampling hypotheses. The finite-source Green construction uses the
same amplitude in the regulator source, but does not solve the matter equation
or provide a self-consistent evolving pair.

## Open gate: coupled slow-time convergence

Issue: Full convergence of one freely evolved native history over
`T = ε² t` is unproved.

Why it matters: A local consistency bound and a scalar mode estimate do not
control the coupled error at all spatial frequencies for `O(ε⁻²)` native time.

Symptoms: `regulator_mode_slow_time` assumes a positive root gap and a forcing
bound for one mode. The periodic zero mode has no positive gap;
`periodic_poisson_zero_source` excludes any nonzero unneutralized periodic
Poisson preparation. The infinite-lattice Green comparison supplies a static
source response, not an evolving error estimate. Its rescaled source identity
does not establish the slow-profile Taylor bound required by
`joint_residual_bounds`.

Expected symptoms: A theorem with one native Ψ–χ history, prepared data,
explicit topology/norm and boundary class, a bound on both coupled errors
uniform on a fixed slow-time interval, and an error tending to zero with ε.

Root cause: The χ equation has an independent propagating complex regulator
mode. Near-zero spatial frequencies have no uniform modal root gap, and the
current estimates do not control their collective response or the nonlinear
feedback from the evolving matter envelope.

Corrective action: Work on the infinite lattice with a stated localization
class; derive a weighted Green/energy estimate for the low-frequency regulator
response, identify well-prepared two-layer χ data, and close a coupled
stability estimate using the already proved joint residual. Keep periodic
zero-mode failure as a regression test. Do not submit a convergence claim to
LeanPool until this gate is proved and the owner audit passes.

No action, stencil, or parameter was changed. No `sorry`, custom axiom, or
simulation is used in the compiled owner chain.
