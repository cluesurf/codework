(defn manhattan [{:keys [x y]}]
  (+ (js/Math.abs x) (js/Math.abs y)))

(assert (= (manhattan {:x -3 :y 4}) 7))
