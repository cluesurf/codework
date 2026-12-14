(defn second-value [[_ kept]]
  kept)

(def numeric-kept (second-value [10 42]))
(def text-kept (second-value ["skip" "keep"]))

(println numeric-kept) ; => 42
(println text-kept)    ; => keep
