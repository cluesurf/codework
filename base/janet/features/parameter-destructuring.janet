(defn manhattan [{:x x :y y}]
  (+ (math/abs x) (math/abs y)))

(print (manhattan {:x -3 :y 4})) # 7
(print (manhattan {:x 0 :y 5}))  # 5
