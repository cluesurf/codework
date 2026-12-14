(defn read-at [nums index]
  (nth nums index))

(def nums [10 20 30])

(println (read-at nums 2)) ; => 30
(try
  (read-at nums 5)
  (catch IndexOutOfBoundsException err
    (println "bounds error:" (.getMessage err))))
