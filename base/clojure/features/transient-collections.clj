(let [builder (-> (transient [])
                  (conj! 1)
                  (conj! 2)
                  (conj! 3))
      result (persistent! builder)]
  (println result) ; => [1 2 3]
  (try
    (conj! builder 4)
    (catch IllegalAccessError err
      (println (.getMessage err)))))
