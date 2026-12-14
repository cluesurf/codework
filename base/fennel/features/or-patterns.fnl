(fn is-weekend [day]
  (match day
    (where (or "Sat" "Sun")) true
    _ false))

(print (is-weekend "Sat"))
(print (is-weekend "Sun"))
(print (is-weekend "Mon"))
