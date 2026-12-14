= Prime Sieve Summary

Bounds: 2 \<= n \< 1000000 \& limit \> 1.

#table(
  columns: (auto, auto, auto, auto),
  align: (left, right, right, left),
  [*Language*], [*Median (us)*], [*Peak Memory (KB)*], [*Status*],
  [Rust], [3,369], [2,976], [pass],
  [Go], [7,840], [6,144], [pass],
  [Python], [84,210], [14,336], [pass],
)

```rust
for prime in 2..limit {
    if prime * prime <= limit && limit > 1 {
        mark_multiples(prime, limit);
    }
}
```

$ T(n) = O(n log log n) $
