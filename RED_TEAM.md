# Top-down review

The leading equations and their local consistency bounds come from the
same live centered update. The spectral estimates now apply to the two
exact error rows of a single native history under explicit input bounds.
Those bounds are placed on the defect and nonlinear force differences,
and Fourier synthesis gives the errors themselves.

## Open gate: coupled slow-time convergence

Issue: Full convergence of one freely evolved native history over
`T = ε² t` is unproved.

The new linear propagation estimates cover the full frequency cube for
`O(ε⁻²)` native time. Integrating the low-frequency pole in three dimensions
removes the need for a uniform nonzero gap. Both massive roots are included.
Exact preparation matches the two reference layers.

`periodic_poisson_zero_source` still excludes any nonzero unneutralized
periodic Poisson preparation. In the infinite-lattice comparison, the
instantaneous Green response is computed from the exact advancing Ψ
history. Removing it from χ cancels the leading density load without
altering the update. The second time difference of the Green response
and the reciprocal higher-order force still drive the χ remainder.

The conditional stability result gives a sitewise supremum bound for
the scaled errors on the infinite lattice over a fixed slow-time
interval. The remaining proof must discharge its spectral input
hypotheses on a nonzero family from the nonlinear dynamics, with
estimates independent of the lattice and time refinement.

The `O(ε)` χ estimate by itself loses a power in the matter-feedback
equation. The temporal-variation estimate can recover that power if
its inverse-square weighted source norm is bounded. This requires
control of the slowly changing density, the oscillatory part of the
massive field, and the far-field tail of the moving Poisson potential.
In particular, a time-varying total source can make an extra inverse
Laplacian singular at low frequency, so the temporal input estimate
must be checked against the exact matter history and cannot be inferred
from localized consistency errors alone.

A LeanPool submission claiming nonlinear convergence still requires
that source estimate, a closed matter stability bound, and an owner audit.

No action, stencil, or parameter was changed. No `sorry`, custom axiom, or
simulation is used in the compiled owner chain.
