# MATLAB Binding

Variable scoping assignment destructuring and lexical visibility.

## Blank discard identifier

- Feature slug: `blank-discard-identifier`
- Support: built in

Ignore an unused value or binding explicitly with a dedicated placeholder name.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: built in

Associate a name with a compile time constant.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Function scope

- Feature slug: `function-scope`
- Support: built in

Share a local binding across blocks of a function.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Block scope

- Feature slug: `block-scope`
- Support: unsupported

Limit a binding to a syntactic block.

## Compound assignment

- Feature slug: `compound-assignment`
- Support: unsupported

Combine an operation and assignment with a single evaluation of the target location.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported

Make declared variables read-only unless mutability is requested explicitly.
