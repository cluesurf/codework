#let first = "Ada"
#let last = "Lovelace"
#let full-name = first + " " + last

#let join-text(left, right) = left + right

#assert.eq(full-name, "Ada Lovelace")
#assert.eq(join-text("v", "2"), "v2")
