# Term Binding

Variable scoping assignment destructuring and lexical visibility.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: built in
- Reference: https://term.surf/guides

save bindings are immutable unless mutable state is declared.

```tree
save limit, mark 64
save count, mark 0, flex true
```
