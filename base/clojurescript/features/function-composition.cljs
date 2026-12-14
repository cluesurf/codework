(defn increment [x] (inc x))
(defn square [x] (* x x))

(def inc-then-square (comp square increment))

(assert (= (inc-then-square 4) 25))
