(def point {:x 3 :y 4})
(def entry ["Ada" 42])

(let [{:x x :y y} point
      [name score] entry]
  (printf "x=%d y=%d name=%s score=%d" x y name score))
