(fn halvings [initial]
  (var current initial)
  (var steps 0)
  (while (> current 1)
    (set current (// current 2))
    (set steps (+ steps 1)))
  steps)

(print (halvings 16))
(print (halvings 1))
