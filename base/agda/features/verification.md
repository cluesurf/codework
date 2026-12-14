# Agda Verification

Contracts dependent proofs totality and model checking.

## Cubical paths

- Feature slug: `cubical-paths`
- Support: built in
- Reference: https://agda.readthedocs.io/en/stable/language/cubical.html

Represent equalities using terms varying over an interval.

## Higher inductive types

- Feature slug: `higher-inductive-types`
- Support: built in

Specify constructors for paths as well as points.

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

## Tactic scripts

- Feature slug: `tactic-scripts`
- Support: library

Construct proofs through operations on goals.
