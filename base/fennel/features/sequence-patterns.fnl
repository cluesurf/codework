(fn ends-sum [items]
  (match items
    [first second & rest]
    (+ first (if (> (length rest) 0) (. rest (length rest)) second))
    [only] only
    [] 0))

(print (ends-sum [10 20 30 5]))
(print (ends-sum [9]))
(print (ends-sum []))
