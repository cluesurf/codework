(defn make-tree [depth]
  (if (<= depth 0)
    (tuple nil nil)
    [(make-tree (- depth 1)) (make-tree (- depth 1))]))

(defn check-tree [node]
  (if (nil? (node 0))
    1
    (+ 1 (check-tree (node 0)) (check-tree (node 1)))))

(defn run-binary-trees [requested]
  (def min-depth 4)
  (def effective-max (max (+ min-depth 2) requested))
  (def stretch-depth (+ effective-max 1))
  (def stretch-check (check-tree (make-tree stretch-depth)))
  (def long-lived-tree (make-tree effective-max))
  (def depths @[])

  (var depth min-depth)
  (while (<= depth effective-max)
    (def iterations (blshift 1 (+ (- effective-max depth) min-depth)))
    (var total 0)
    (for _ 0 iterations
      (+= total (check-tree (make-tree depth))))
    (array/push depths [iterations depth total])
    (+= depth 2))

  {:stretch-depth stretch-depth
   :stretch-check stretch-check
   :depths depths
   :effective-max effective-max
   :long-lived-check (check-tree long-lived-tree)})
