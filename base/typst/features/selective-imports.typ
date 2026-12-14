// Imports only `min` and `max` from `stats.typ`; `abs` remains unbound.
#import "stats.typ": min, max

#let low = min(3, 7)
#let high = max(3, 7)

#assert.eq(low, 3)
#assert.eq(high, 7)
