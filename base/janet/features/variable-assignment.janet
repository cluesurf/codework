(defn update-score []
  (var score 10)
  (set score (+ score 15))
  (set score 40)
  score)

(print (update-score)) # 40
