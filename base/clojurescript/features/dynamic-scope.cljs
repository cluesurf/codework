(def ^:dynamic *scale* 2)

(defn scaled [value]
  (* value *scale*))

(defn with-scale-ten [value]
  (binding [*scale* 10]
    (scaled value)))

(assert (= (scaled 4) 8))
(assert (= (with-scale-ten 4) 40))
