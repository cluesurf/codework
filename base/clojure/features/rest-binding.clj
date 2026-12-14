(defn split-sequence [[head & tail]]
  {:head head :tail (vec tail)})

(def full-split (split-sequence [10 20 30 40]))
(def single-split (split-sequence [7]))

(println full-split)   ; => {:head 10, :tail [20 30 40]}
(println single-split) ; => {:head 7, :tail []}
