(setv chained (** 2 3 2))
(setv simple (** 3 4))
(setv negated (- (** 2 2)))

(assert (= chained 512))
(assert (= simple 81))
(print chained simple negated) ; => 512 81 -4
