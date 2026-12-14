(import hy)

(setv left 'ready)
(setv right 'ready)
(setv paused 'paused)

(assert (isinstance left hy.models.Symbol))
(print (= left right))  ; => True
(print (= left paused)) ; => False
