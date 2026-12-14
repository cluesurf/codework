// Typst uses `#` for code mode, `$` for math mode, and `@` for references.
#let summarize-sigils() = {
  let count = 2
  let scores = (10, 20)
  let meta = (active: 1)
  count + scores.len() + meta.active - 1
}

= Score Summary <scores>
See @scores where $ n = #summarize-sigils() $.

#assert.eq(summarize-sigils(), 4)
