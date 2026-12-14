# Term Verification

Contracts dependent proofs totality and model checking.

## Decreases clauses

- Feature slug: `decreases-clauses`
- Support: built in
- Reference: https://dafny.org/dafny/OnlineTutorial/Termination

Provide a well founded measure for recursion or loops.

## Class invariants

- Feature slug: `class-invariants`
- Support: built in

Require consistency at defined object boundaries.

## Loop invariants

- Feature slug: `loop-invariants`
- Support: built in

State properties preserved at each iteration boundary.

## Postconditions

- Feature slug: `postconditions`
- Support: built in

Specify guarantees about successful results.

## Preconditions

- Feature slug: `preconditions`
- Support: built in
- Reference: https://term.surf/guides

Compile-time have contracts verified by term prove before code generation.

```tree
task safe-divide
  take numerator, like integer
  take denominator, like integer
  have is-above denominator, 0
  like integer
  back divide(numerator, denominator)

task ratio
  like integer
  back safe-divide(42, 7)
```

## Proof extraction

- Feature slug: `proof-extraction`
- Support: built in
- Reference: https://term.surf/guides

Optional Lean 4 theorem export via term prove --lean with replayable deck.proof bundles.

## Refinement types

- Feature slug: `refinement-types`
- Support: built in
- Reference: https://term.surf/guides

Predicate-constrained invariants and bounds checked ahead of time by term prove.

## Totality checking

- Feature slug: `totality-checking`
- Support: built in
- Reference: https://idris2.readthedocs.io/en/latest/tutorial/theorems.html

Static loop termination, list bounds, and division-by-zero verification.
