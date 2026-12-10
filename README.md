# OMEGA CEGIS-Lean

Research target: a deterministic multitape Turing machine deciding encoded 3-SAT in O(N) steps, where N is the input bit length. This is an open research target, not a claimed result.

Architecture inspired by [Google Research's certificate generation project](https://github.com/google-research/symmetric-q-stability-lean): Python candidate synthesis, counterexample-guided refinement, generated Lean certificates, independent kernel verification, and bounded GitHub Actions batches.

Acceptance requires a concrete machine, universal correctness on all encoded inputs, and a universal linear transition bound. Finite tests and timeouts never count as proofs. No sorry or assumed target theorem.
