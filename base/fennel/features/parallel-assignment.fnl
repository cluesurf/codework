(fn swap [first second]
  (var left first)
  (var right second)
  (set (left right) (values right left))
  (values left right))

(print (swap 1 2))
