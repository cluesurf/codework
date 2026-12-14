# Tcl Binding

Variable scoping assignment destructuring and lexical visibility.

## Dynamic scope

- Feature slug: `dynamic-scope`
- Support: built in

Resolve a binding from the active call chain.

## Function scope

- Feature slug: `function-scope`
- Support: built in

Share a local binding across blocks of a function.

## Parallel assignment

- Feature slug: `parallel-assignment`
- Support: built in

Evaluate right sides before writing multiple destinations.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: workaround

Resolve free names using surrounding source scopes.
