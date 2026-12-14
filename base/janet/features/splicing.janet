(def middle [2 3 4])
(def empty-middle [])

(def spliced-list ~(1 ,;middle 5))
(def spliced-empty ~(1 ,;empty-middle 5))
(def inline-tuple [1 ;middle 5])

(pp spliced-list)  # (1 2 3 4 5)
(pp spliced-empty) # (1 5)
(pp inline-tuple)  # (1 2 3 4 5)
