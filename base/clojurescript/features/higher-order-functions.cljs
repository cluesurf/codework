(defn apply-twice [f value]
  (f (f value)))

(assert (= (apply-twice #(+ % 3) 4) 10))
