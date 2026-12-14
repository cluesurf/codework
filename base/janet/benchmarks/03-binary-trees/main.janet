(defn make-tree [depth]
  (if (<= depth 0)
    [nil nil]
    [(make-tree (- depth 1)) (make-tree (- depth 1))]))

(defn check-tree [node]
  (if (nil? (node 0))
    1
    (+ 1 (check-tree (node 0)) (check-tree (node 1)))))

(defn main [& args]
  (def raw-depth (get args 1))
  (def requested (if raw-depth (math/floor (or (scan-number raw-depth) 14)) 14))
  (def min-depth 4)
  (def effective-max (max (+ min-depth 2) requested))
  (def stretch-depth (+ effective-max 1))

  (def stretch-tree (make-tree stretch-depth))
  (print (string/format "stretch tree of depth %.0f\t check: %.0f" stretch-depth (check-tree stretch-tree)))

  (def long-lived-tree (make-tree effective-max))

  (var depth min-depth)
  (while (<= depth effective-max)
    (def iterations (blshift 1 (+ (- effective-max depth) min-depth)))
    (var total 0)
    (for _ 0 iterations
      (+= total (check-tree (make-tree depth))))
    (print (string/format "%.0f\t trees of depth %.0f\t check: %.0f" iterations depth total))
    (+= depth 2))

  (print (string/format "long lived tree of depth %.0f\t check: %.0f" effective-max (check-tree long-lived-tree))))
