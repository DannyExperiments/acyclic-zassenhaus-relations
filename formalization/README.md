# Partial Lean formalization of triangle power identities

[Supporting.lean](Supporting.lean) verifies triangle power identities. The Lean file checks the elementary abstract conjugation-power algebra and the concrete valuations. The pro-p realization and Lie-algebra deductions are in the full proof.

With the pinned toolchain available, run from this directory:

    lake build
    lean -DwarningAsError=true Supporting.lean

See the [axiom report](../receipts/lean-axioms.txt) and [fresh-build receipt](../receipts/lean-fresh.txt).
