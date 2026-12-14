#let total = decimal("0.1") + decimal("0.2")
#let price = decimal("19.99") * decimal("3")

#assert.eq(total == decimal("0.3"), true)
#assert.eq(price, decimal("59.97"))
