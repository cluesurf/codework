proc summarize(): int =
  let count = 42
  let scores = @[1.5, 2.5]
  count + scores.len

echo summarize()
