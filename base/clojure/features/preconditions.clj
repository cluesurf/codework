(defn safe-div [a b]
  {:pre [(not (zero? b))]}
  (/ a b))

(println (safe-div 10 2)) ; => 5
(try
  (safe-div 10 0)
  (catch AssertionError err
    (println (.getMessage err))))
