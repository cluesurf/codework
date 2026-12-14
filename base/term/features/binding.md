# Term Binding

Variable scoping assignment destructuring and lexical visibility.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: built in
- Reference: https://term.surf/guides

firm declares immutable bindings while flex declares mutable locals updated with save.

```tree
task increment
  like number
  firm step, 1
  flex count, 0
  save count, add(count, step)
  back count
```
