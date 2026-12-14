# Janet evaluates file-level forms top to bottom with no main wrapper required.
(def left 6)
(def right 7)
(def total (* left right))

(print total) # 42
