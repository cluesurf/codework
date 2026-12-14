#let badge = "\u{03BB} \u{1F680}"
#let scalars = badge.codepoints().map(str.to-unicode)

#assert.eq(badge, "λ 🚀")
#assert.eq(scalars, (0x03BB, 0x0020, 0x1F680))
