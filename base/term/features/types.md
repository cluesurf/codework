# Term Types

Static and dynamic typing inference narrowing and type computation.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Flow narrowing

- Feature slug: `flow-narrowing`
- Support: built in

Refine known types along branches of control flow.

## Local inference

- Feature slug: `local-inference`
- Support: built in

Infer a binding type from its initializer and context.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

## Non-empty and bounded numeric types

- Feature slug: `non-empty-and-bounded-numeric-types`
- Support: built in

Constrain integer ranges or non-empty intervals directly within declared types.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://term.surf/guides

Explicit optional forms with zero unchecked null.

```tree
form patch-field
  head t
  case keep
  case clear
  case set
    link value, like t

form user-patch
  link nickname, like patch-field, like text
```

## Recursive types

- Feature slug: `recursive-types`
- Support: built in

Refer to a type inside its own definition.

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://term.surf/guides

Static type checking across all four emitted targets.

```tree
task format-endpoint
  take host, like text
  take port, like number
  like text
  back 'https://{host}:{port}'
```

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://term.surf/guides

Local binding inference with explicit task and form signatures.

```tree
load @term/base/hash
  find hash

task defaults
  like hash
  save table, make hash
  table.set('limit', 10)
  back table
```

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.

## Dynamic typing

- Feature slug: `dynamic-typing`
- Support: unsupported

Determine applicable operations from values during execution.
