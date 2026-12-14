# Plain `def` bindings are immutable; mutable variables require explicit `var`.
(def base 10)
(def next-value (+ base 5))

(var count 0)
(+= count 1)
(+= count 1)

(printf "base=%d next=%d count=%d" base next-value count)
