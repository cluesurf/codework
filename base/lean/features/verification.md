# Lean 4 Verification

Contracts dependent proofs totality and model checking.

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

## Indexed families

- Feature slug: `indexed-families`
- Support: built in

Make constructor availability depend on index values.

## Positivity checking

- Feature slug: `positivity-checking`
- Support: built in

Restrict recursive occurrences in inductive declarations.

## Proof irrelevance

- Feature slug: `proof-irrelevance`
- Support: built in
- Reference: https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/

Treat proofs of the same proposition as indistinguishable by conversion.

## Tactic scripts

- Feature slug: `tactic-scripts`
- Support: built in

Construct proofs through operations on goals.

## Universe polymorphism

- Feature slug: `universe-polymorphism`
- Support: built in

Abstract a definition over type universe levels.
