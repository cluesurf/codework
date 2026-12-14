#let circle-area(radius) = calc.pi * radius * radius

#let area = circle-area(2.5)
#let positive-infinity = float.inf
#let not-a-number = float.nan

#assert(calc.abs(area - 19.634954084936208) < 1e-12)
#assert.eq(float.is-infinite(positive-infinity), true)
#assert.eq(float.is-nan(not-a-number), true)
#assert.eq(not-a-number != not-a-number, true)
