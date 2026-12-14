(defn add-one [value]
  (+ value 1))

(defn square [value]
  (* value value))

(defn apply-all [steps initial]
  (reduce (fn [current step] (step current)) initial steps))

(print (apply-all [add-one square] 3)) # 16
