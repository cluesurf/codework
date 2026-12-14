(let [builder (transient [])
      _ (-> builder (conj! 1) (conj! 2) (conj! 3))
      frozen (persistent! builder)
      threw? (try
               (conj! builder 4)
               false
               (catch :default _ true))]
  (assert (= frozen [1 2 3]))
  (assert (true? threw?)))
