(def ^:dynamic *scale* 2)

(defn scaled [value]
  (* value *scale*))

(defn with-scale-ten [value]
  (binding [*scale* 10]
    (scaled value)))

(println (scaled 4))         ; => 8
(println (with-scale-ten 4)) ; => 40
