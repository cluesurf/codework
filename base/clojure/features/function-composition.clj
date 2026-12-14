(defn increment [x]
  (inc x))

(defn square [x]
  (* x x))

(def increment-then-square (comp square increment))

(println (increment-then-square 4)) ; => 25
