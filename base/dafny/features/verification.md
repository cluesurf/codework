# Dafny Verification

Contracts dependent proofs totality and model checking.

## Contract inheritance

- Feature slug: `contract-inheritance`
- Support: built in

Combine inherited obligations and guarantees across overrides.

## Decreases clauses

- Feature slug: `decreases-clauses`
- Support: built in
- Reference: https://dafny.org/dafny/OnlineTutorial/Termination

Provide a well founded measure for recursion or loops.

## Frame conditions

- Feature slug: `frame-conditions`
- Support: built in

Bound the locations a routine may change.

## Ghost state

- Feature slug: `ghost-state`
- Support: built in

Store verification information omitted from executable behavior.

## Read frames

- Feature slug: `read-frames`
- Support: built in

Specify which heap locations a function may observe.

## Guarded corecursion

- Feature slug: `guarded-corecursion`
- Support: built in

Restrict production of infinite structures to ensure progress.

## Loop invariants

- Feature slug: `loop-invariants`
- Support: built in

State properties preserved at each iteration boundary.

## Old values

- Feature slug: `old-values`
- Support: built in

Refer to the entry state in a postcondition.

## Positivity checking

- Feature slug: `positivity-checking`
- Support: built in

Restrict recursive occurrences in inductive declarations.

## Postconditions

- Feature slug: `postconditions`
- Support: built in

Specify guarantees about successful results.

## Preconditions

- Feature slug: `preconditions`
- Support: built in

Specify obligations that callers must establish.

## Refinement types

- Feature slug: `refinement-types`
- Support: built in

Restrict values using predicates checked by verification.

## Totality checking

- Feature slug: `totality-checking`
- Support: built in
- Reference: https://idris2.readthedocs.io/en/latest/tutorial/theorems.html

Check coverage and termination of definitions.

## Class invariants

- Feature slug: `class-invariants`
- Support: workaround

Require consistency at defined object boundaries.

## Proof extraction

- Feature slug: `proof-extraction`
- Support: workaround

Translate computational content into another programming language.
