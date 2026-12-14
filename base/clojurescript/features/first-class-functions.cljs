(defn add-one [x] (inc x))
(defn square [x] (* x x))

(def operations [add-one square])
(def result (reduce (fn [acc f] (f acc)) 3 operations))

(assert (= result 16))
