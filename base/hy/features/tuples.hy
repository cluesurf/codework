(setv pioneer #("Ada" 1843))
(setv name (get pioneer 0))
(setv year (get pioneer 1))

(assert (= name "Ada"))
(assert (= year 1843))
(print name year) ; => Ada 1843
