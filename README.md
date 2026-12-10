# OMEGA CEGIS-Lean V3

Research target: a deterministic finite two-tape Turing machine deciding CNF-SAT in linear time in a self-delimiting binary encoding of formulas. This is an open target, not a claimed theorem.

Inspired by [Google Research's certificate generation project](https://github.com/google-research/symmetric-q-stability-lean/tree/main/generators): Python is untrusted, generated Lean code is checked by the kernel.

- `Omega/Machine.lean`: finite transition table, absorbing halt states, binary encoding, exact step budget, universal Target.
- `synthesis/machines.py`: bounded indexed enumeration interleaved with adaptive mutation, counterexample corpus and resumable JSON checkpoint. A budget failure rejects only the particular machine/bound pair.
- `generators/candidate_proofs.py`: concrete machine definitions, finite Python/Lean encoding and trace checks, tactic portfolios for universal halting and correctness, and final theorem assembly only after every obligation passes.
- `generators/proof_search.py`: generic machine lemmas.
- `generators/invariants.py`: automatic abstract reachability invariant generation and universal induction proof attempts.
- `synthesis/test_machines.py`: encoding, simulator, decoder and SAT oracle regression tests.
- GitHub Actions: four shards, cache-backed checkpoint restoration, artifacts and logs.

Run locally:
```sh
python3 -m unittest discover -s synthesis -p 'test_*.py'
python3 synthesis/machines.py --seed 0 --count 10000 --resume
lake update
lake build
python3 generators/proof_search.py
python3 generators/invariants.py
python3 generators/candidate_proofs.py
```

Limitations: finite resource caps (32 working states, c,d <=256 for indexed enumeration), two tapes, restricted tactic templates, no complete invariant synthesis, no guaranteed convergence. Checkpoints are cache-backed and may be evicted. Encoding injectivity and NP-completeness/connection to a standard complexity-theory model still need universal formal proofs. Finite trace agreement is not a proof of simulator equivalence. A true final_target would certify the encoded decision problem for the specific machine; a separate complexity-theory bridge is needed for P=NP. No finite benchmark or failed proof attempt decides the research question.
