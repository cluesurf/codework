(fn manhattan [{: x : y}]
  (+ (math.abs x) (math.abs y)))

(print (manhattan {:x -3 :y 4}))
(print (manhattan {:x 0 :y 5}))
