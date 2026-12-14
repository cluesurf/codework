(fn multiply-matrices [size left right]
  (local cells (* size size))
  (local product [])
  (for [index 1 cells]
    (tset product index 0.0))

  (for [row 0 (- size 1)]
    (local row-offset (* row size))
    (for [inner 0 (- size 1)]
      (local left-value (. left (+ row-offset inner 1)))
      (local inner-offset (* inner size))
      (for [column 0 (- size 1)]
        (local idx (+ row-offset column 1))
        (tset product idx (+ (. product idx) (* left-value (. right (+ inner-offset column 1))))))))

  (var trace 0.0)
  (var total 0.0)
  (for [index 0 (- size 1)]
    (set trace (+ trace (. product (+ (* index size) index 1)))))
  (for [index 1 cells]
    (set total (+ total (. product index))))

  (local middle (math.floor (/ size 2)))
  {: size
   : trace
   : total
   :first-corner (. product 1)
   :middle-corner (. product (+ (* middle size) middle 1))
   :last-corner (. product cells)})

{: multiply-matrices}
