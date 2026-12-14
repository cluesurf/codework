# Workaround: emulate exhaustive score classification by summing range predicates
# into a branch index for switch (⨬).
ClassifyScore ← |1.1 (
  ⨬("retry"|"passing"|"strong"|"perfect")
  + + ⊃(=100 | ≥80 | ≥60)
)

Results ← {
  ClassifyScore 100
  ClassifyScore 88
  ClassifyScore 65
  ClassifyScore 42
}

⍤ "unexpected score tiers" ≍ {"perfect" "strong" "passing" "retry"} Results
&p Results
