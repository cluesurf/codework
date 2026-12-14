(set 'temp 22)
(set 'tier
  (cond
    ((>= temp 30) "hot")
    ((>= temp 15) "mild")
    (true "cold")))

(println tier)
