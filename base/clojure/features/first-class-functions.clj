(defn add-one [x]
  (inc x))

(defn square [x]
  (* x x))

(defn apply-all [operations value]
  (reduce (fn [acc operation] (operation acc)) value operations))

(println (apply-all [add-one square] 3)) ; => 16
