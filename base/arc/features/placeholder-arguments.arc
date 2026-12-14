; Bracket syntax binds a single implicit _ argument
(let incremented (map [+ _ 1] '(1 2 3))
  (prn incremented))

; Multi-argument functions name parameters explicitly, or partially apply via _
(with (diff (fn (a b) (- a b))
       from-ten [- 10 _])
  (prn (diff 10 4))
  (prn (from-ten 4)))
