# Term Functions

Call protocols closures parameter passing and evaluation order.

## Named arguments

- Feature slug: `named-arguments`
- Support: built in
- Reference: https://term.surf/guides

Explicit bind clauses checked against take parameter names.

```tree
task safe-divide
  take numerator, like number
  take denominator, like number
  have is-above(denominator, 0)
  like number
  back divide(numerator, denominator)

save quotient, call safe-divide
  bind numerator, 42
  bind denominator, 7
```

Tradeoff: More verbose than positional calls for short arithmetic helpers, where concise call(a, b) stays available.
