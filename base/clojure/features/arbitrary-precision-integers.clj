(defn factorial [n]
  (reduce *' 1N (range 1 (inc n))))

(def two-to-100 (reduce *' 1N (repeat 100 2N)))

(println two-to-100)     ; => 1267650600228229401496703205376N
(println (factorial 30)) ; => 265252859812191058636308480000000N
