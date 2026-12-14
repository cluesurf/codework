;; `local` bindings are immutable by default; mutable bindings require `var`.
(local base 10)
(local next-value (+ base 5))

(var count 0)
(set count (+ count 1))
(set count (+ count 1))

(print base next-value count)
