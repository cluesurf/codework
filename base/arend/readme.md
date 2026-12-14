# Arend

Arend is a dependently typed theorem prover built on homotopy type theory with a primitive interval type, higher inductive types, and proof-irrelevant propositions. It runs on the JVM and checks structural termination and universe levels directly during typechecking.

## Implementation notes

- Each benchmark is self-contained over Arend's built-in `Prelude` (`Nat`, `=`, `idp`, `path`, `coe`, `I`) so verification does not depend on an external standard library checkout.
- `Code.ard` holds the datatypes, recursive functions, path combinators, and proofs, while `Test.ard` imports `Code` and instantiates concrete witness checks.
- Natural number commutativity builds `pmap`, `sym`, and `trans` directly from interval paths and `coe` to prove right identity and commutativity of unary addition.
- Sorted insertion uses dependent `\case ... \as b, idp : ... = b` elimination to keep comparator equations in scope across sortedness and membership proofs.
- The mutual exclusion protocol records process phases, lock ownership, transitions, and reachability, deriving `Not (And (processOne s = Critical) (processTwo s = Critical))` for every reachable state.

## Trade-offs

- Interval-based paths make functional extensionality and congruence constructions compact without axiom postulates.
- Explicit elimination and lack of automated SMT tactics make large algebraic or combinational proofs more manual than in solver-backed verifiers.
