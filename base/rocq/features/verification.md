# Rocq (formerly Coq) Verification

Contracts dependent proofs totality and model checking.

## Decreases clauses

- Feature slug: `decreases-clauses`
- Support: built in
- Reference: https://dafny.org/dafny/OnlineTutorial/Termination

Provide a well founded measure for recursion or loops.

## Definitional equality

- Feature slug: `definitional-equality`
- Support: built in

Treat terms related by computation as equal during checking.

## Dependent functions

- Feature slug: `dependent-functions`
- Support: built in

Let the result type mention an argument value.

## Dependent pairs

- Feature slug: `dependent-pairs`
- Support: built in

Let the second component type depend on the first value.

## Equality transport

- Feature slug: `equality-transport`
- Support: built in

Move a proof or value across proven equality.

## Guarded corecursion

- Feature slug: `guarded-corecursion`
- Support: built in

Restrict production of infinite structures to ensure progress.

## Indexed families

- Feature slug: `indexed-families`
- Support: built in

Make constructor availability depend on index values.

## Positivity checking

- Feature slug: `positivity-checking`
- Support: built in

Restrict recursive occurrences in inductive declarations.

## Proof extraction

- Feature slug: `proof-extraction`
- Support: built in

Translate computational content into another programming language.

## Proof irrelevance

- Feature slug: `proof-irrelevance`
- Support: built in
- Reference: https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/

Treat proofs of the same proposition as indistinguishable by conversion.

## Refinement types

- Feature slug: `refinement-types`
- Support: built in

Restrict values using predicates checked by verification.

## Tactic scripts

- Feature slug: `tactic-scripts`
- Support: built in

Construct proofs through operations on goals.

## Totality checking

- Feature slug: `totality-checking`
- Support: built in
- Reference: https://idris2.readthedocs.io/en/latest/tutorial/theorems.html

Check coverage and termination of definitions.

## Typed holes

- Feature slug: `typed-holes`
- Support: built in

Report a missing term with its expected type and context.

## Universe polymorphism

- Feature slug: `universe-polymorphism`
- Support: built in

Abstract a definition over type universe levels.
