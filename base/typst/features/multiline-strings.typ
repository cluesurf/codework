#let address = "Line 1
Line 2"

#let lines = address.split("\n")

#assert.eq(lines.len(), 2)
#assert.eq(lines.at(0), "Line 1")
#assert.eq(lines.at(1), "Line 2")
