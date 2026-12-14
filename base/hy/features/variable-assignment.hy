(defn run-updates []
  (setv score 10)
  (setv score (+ score 15))
  (setv score 40)
  score)

(print (run-updates)) ; => 40
