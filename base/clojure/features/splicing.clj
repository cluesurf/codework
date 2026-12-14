(let [middle [2 3 4]
      flat `[1 ~@middle 5]
      trimmed `[1 ~@[] 5]]
  (println (count flat)) ; => 5
  (println flat)         ; => [1 2 3 4 5]
  (println trimmed))     ; => [1 5]
