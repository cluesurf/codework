#let point = (x: 3, y: 4)
#let pair = ("Ada", 42)

#let (x: x, y: y) = point
#let (name, score) = pair

#assert.eq((x, y), (3, 4))
#assert.eq((name, score), ("Ada", 42))
