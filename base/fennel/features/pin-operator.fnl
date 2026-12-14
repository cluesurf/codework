(fn match-pinned [expected pair]
  (match pair
    [(= expected) value] value
    _ "mismatch"))

(print (match-pinned 42 [42 "ok"]))
(print (match-pinned 42 [99 "no"]))
