# Term Generics

Parametric polymorphism constraints variance and type classes.

## Associated types

- Feature slug: `associated-types`
- Support: built in

Let an implementation choose a member type.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: built in

Require a type argument to meet stated constraints.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://term.surf/guides

Indented head declarations inside form and task blocks.

```tree
form cache-entry
  head k
  head v
  link key, like k
  link value, like v
  link expires-at, like number
```

Tradeoff: Takes more vertical lines than inline <K, V> syntax.

## Monomorphization

- Feature slug: `monomorphization`
- Support: built in

Compile generic code into specialized machine code for each concrete type argument.

## Type classes

- Feature slug: `type-classes`
- Support: built in

Resolve overloaded operations through instances.
