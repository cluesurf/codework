#let items = (10, 20, 30, 40, 50)
#let middle = items.slice(1, 4)

#assert.eq(middle, (20, 30, 40))
#assert.eq(middle.sum(), 90)
