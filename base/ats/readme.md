# ATS

ATS (Applied Type System, ATS2/Postiats) is a statically typed systems functional language combining dependent types, linear views, and theorem proving in a static layer that erases completely during compilation to C without requiring a garbage collector.

## Implementation notes

- Each benchmark places static propositions (`dataprop`), erased proof functions (`prfun`), dependent indexed datatypes, and verified dynamic functions in `code.dats`, while `test.dats` includes `code.dats`, instantiates the proofs, and executes concrete checks via `patscc`.
- Natural number commutativity defines an inductive `ADD(a, b, r)` proposition and proves `add_zero_left`, `add_zero_right`, `add_succ_right`, and `add_commutativity` with explicit termination metrics `.<n>.`, paired with a proof-carrying `add_nat` function.
- Sorted insertion uses a lower-bound and length-indexed datatype `slist(lo, n)` so sortedness and length increment are enforced statically by the ATS constraint solver, accompanied by a membership check `member_slist` and proof proposition `MEMBER`.
- The mutual exclusion protocol encodes phase and lock-owner indices directly into `pstate(p1, p2, owner)` with static `safe` and `mutex` predicates, verifying `safe_implies_mutex` and every transition inside the static linear-arithmetic solver.

## Trade-offs

- Erasing all proof terms and dependent indices during C compilation yields zero-overhead native binaries with machine-checked invariants.
- Managing explicit static indices, proof terms, and termination metrics adds syntactic complexity compared to SMT-automated verifiers.
