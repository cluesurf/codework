(defn add-one [value]
  (+ value 1))

(defn square [value]
  (* value value))

(defn apply-all [operations initial]
  (setv current initial)
  (for [operation operations]
    (setv current (operation current)))
  current)

(print (apply-all [add-one square] 3)) ; => 16
