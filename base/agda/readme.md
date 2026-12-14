# Agda

Agda is a dependently typed functional programming language and proof assistant grounded in Martin-Lof type theory. Proofs are written directly as total functions by dependent pattern matching and checked for coverage, strict positivity, and structural termination.

## Implementation notes

- Every benchmark runs under `agda --safe` with zero external library dependencies so typechecking verifies totality and soundness without axioms or `agda-stdlib` installation.
- `Code.agda` defines the inductive datatypes, specifications, and constructive proof terms while `Test.agda` imports `Code` and instantiates concrete verification witnesses.
- Natural number addition uses dependent equality (`_≡_`) with `cong` and `trans` to prove right identity, right successor distribution, and commutativity.
- Sorted insertion uses explicit `with`-abstraction over the boolean comparator to establish both `Sorted` preservation and bidirectional `Member` equivalence.
- The mutual exclusion protocol models process phases, lock ownership, and reflexive-transitive reachability, proving `¬ (processOne s ≡ Critical × processTwo s ≡ Critical)` constructively.

## Trade-offs

- Direct pattern matching keeps proof terms transparent and easy to audit without an opaque tactic interpreter.
- Constructing every proof term explicitly without built-in SMT solvers increases manual effort for larger arithmetic and state-space obligations.
