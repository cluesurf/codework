(defn ends-sum [items]
  (match items
    ([head & rest] (> (length rest) 0)) (+ head (last rest))
    ([only] (= (length items) 1)) only
    (empty (= (length empty) 0)) 0))

(print (ends-sum [10 20 30 5])) # 15
(print (ends-sum [9]))          # 9
(print (ends-sum []))           # 0
