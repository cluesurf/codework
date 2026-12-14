# Mizar Verification

Contracts dependent proofs totality and model checking.

## Definitional equality

- Feature slug: `definitional-equality`
- Support: built in

Treat terms related by computation as equal during checking.

## Dependent functions

- Feature slug: `dependent-functions`
- Support: built in

Let the result type mention an argument value.

## Indexed families

- Feature slug: `indexed-families`
- Support: built in

Make constructor availability depend on index values.

## Postconditions

- Feature slug: `postconditions`
- Support: built in

Specify guarantees about successful results.

## Preconditions

- Feature slug: `preconditions`
- Support: built in

Specify obligations that callers must establish.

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

## Proof extraction

- Feature slug: `proof-extraction`
- Support: unsupported

Translate computational content into another programming language.

## Tactic scripts

- Feature slug: `tactic-scripts`
- Support: unsupported

Construct proofs through operations on goals.
