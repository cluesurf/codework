#let poem = ```
    first
      second
    ```.text

#let lines = poem.split("\n")

#assert.eq(lines, ("first", "  second"))
#assert.eq(poem.starts-with("first"), true)
