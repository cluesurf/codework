(local {: min : max} (require :stats))

;; Only `min` and `max` are bound here; referencing `abs` is a compile-time error.
(print (min 3 7))
(print (max 3 7))
