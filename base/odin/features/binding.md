# Odin Binding

Variable scoping assignment destructuring and lexical visibility.

## Implicit context system

- Feature slug: `implicit-context-system`
- Support: built in
- Reference: https://odin-lang.org/docs/overview/#implicit-context-system

Pass ambient execution context such as allocators and loggers implicitly across calls.

## Blank discard identifier

- Feature slug: `blank-discard-identifier`
- Support: built in

Ignore an unused value or binding explicitly with a dedicated placeholder name.

## Block scope

- Feature slug: `block-scope`
- Support: built in

Limit a binding to a syntactic block.

## Compound assignment

- Feature slug: `compound-assignment`
- Support: built in

Combine an operation and assignment with a single evaluation of the target location.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: built in

Associate a name with a compile time constant.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Parallel assignment

- Feature slug: `parallel-assignment`
- Support: built in

Evaluate right sides before writing multiple destinations.

## Shadowing

- Feature slug: `shadowing`
- Support: built in

Introduce a new binding with an existing spelling.

## Thread local storage

- Feature slug: `thread-local-storage`
- Support: built in

Give each thread an independent instance of a variable.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Assignment expressions

- Feature slug: `assignment-expressions`
- Support: unsupported

Bind a result within a larger expression.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported

Make declared variables read-only unless mutability is requested explicitly.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: unsupported

Keep captured bindings reachable after their defining call returns.
