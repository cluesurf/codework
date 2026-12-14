// Typst exposes no ambient clock, environment, or network primitives here.
#let normalize-name(text) = {
  lower(text.trim())
}

#assert.eq(normalize-name(" Ada "), "ada")
#assert.eq(normalize-name("  LIN  "), "lin")
