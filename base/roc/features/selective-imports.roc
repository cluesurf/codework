module [bounds]

import Stats exposing [min, max]

# Only `min` and `max` enter scope; referencing `abs(-3)` is an unbound-name error.
bounds : I64, I64 -> (I64, I64)
bounds = |a, b|
    (min(a, b), max(a, b))
