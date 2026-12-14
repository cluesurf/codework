# Erlang Binding

Variable scoping assignment destructuring and lexical visibility.

## Blank discard identifier

- Feature slug: `blank-discard-identifier`
- Support: built in

Ignore an unused value or binding explicitly with a dedicated placeholder name.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: built in

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: built in

Make declared variables read-only unless mutability is requested explicitly.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Parameter destructuring

- Feature slug: `parameter-destructuring`
- Support: built in

Unpack records tuples or arrays directly inside function parameter lists.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Single assignment variables

- Feature slug: `single-assignment-variables`
- Support: built in

Allow a variable to acquire one consistent value.

## Unused binding diagnostics

- Feature slug: `unused-binding-diagnostics`
- Support: built in

Reject or warn on unused variables and imports as part of language semantics.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: workaround

Associate a name with a compile time constant.

## Block scope

- Feature slug: `block-scope`
- Support: unsupported

Limit a binding to a syntactic block.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: unsupported

Replace the current value of a mutable binding.
