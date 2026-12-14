(def total
  (+ 1 #_(+ 100 200) 2))

(assert (= total 3))
(js/console.log total)
