# Keep (▽) repeats each element by its aligned integer count and drops zero-count entries.
Items ← {"a" "b" "c"}
Expanded ← ▽ [2 0 3] Items
Nums ← ▽ [1 2] [5 9]

⍤ "expected a a c c c" ≍ {"a" "a" "c" "c" "c"} Expanded
⍤ "expected [5 9 9]" ≍ [5 9 9] Nums
&p {Expanded Nums}
