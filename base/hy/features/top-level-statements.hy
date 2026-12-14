; Execute top-level forms directly without a main function or enclosing class.
(setv left 6)
(setv right 7)
(setv total (* left right))
(assert (= total 42))
(print total) ; => 42
