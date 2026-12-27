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

The exact transport law now identifies the conserved source and
separates its redistribution from the carrier mismatch in the
instantaneous density. The second time difference of the charge
potential is an explicit pairing of changes in the live bond
currents with Green-kernel differences. The new `L¹` propagation
bound accommodates an integrable low-frequency pole, including
one from a varying instantaneous-density monopole.

The state still has to supply the quantitative slow-time estimates.
In particular, prove a uniform endpoint-plus-variation bound of order
`h² ε⁴` for the exact demodulated matter force to control the
carrier contribution to the density source, and an integrable
uniform envelope of order `h² ε⁶` for the remaining regulator
forcing. The charge identity alone places no bound on the magnitude
of its bond currents. The nonlinear estimate must also control how
the resulting χ remainder changes Ψ over the same time interval.

A LeanPool submission claiming nonlinear convergence still requires
that source estimate, a closed matter stability bound, and an owner audit.

The carrier-adjusted work balance is exact for the native two-row
history. Free modal coercivity supplies no bound on the nonlinear
source norms by itself. The centered onsite identity accounts for the
leading reciprocal forces on a symmetric segment. It leaves reference
variation, a cubic increment and the task of matching the segment to
the carrier-adjusted work at native time layers. Spatial summability
and uniform bounds for those terms and the remaining bond work have
yet to be derived from the proposed localized preparations.

The spatial Sobolev theorem and the exact propagation of far-field
decay remove the need to assume square summability of the χ deviation
itself. The accumulated reference-variation estimate still assumes
uniform spatial caps on the errors. It does not bound the full
nonlinear work from the two initial layers. The separate work bounds
must enter the same stability argument.

The exterior-area and cubic onsite contributions now have explicit
slow-time work bounds under the stated spatial and increment caps.
The native midpoint formula is an identity. It does not yet give the
required bound on replacing the midpoint force by the force at the
native layer. The relative charge law cancels the free transport
globally with summable flux, leaving the actual error input. A closed
nonlinear theorem must propagate its energy and charge caps from
initial data and absorb the remaining onsite and consistency errors.

No action, stencil, or parameter was changed. No `sorry`, custom axiom, or
simulation is used in the compiled owner chain.
