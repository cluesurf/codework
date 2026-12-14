(fn make-tree [depth]
  (if (<= depth 0)
      {}
      {:left (make-tree (- depth 1))
       :right (make-tree (- depth 1))}))

(fn check-tree [node]
  (if node.left
      (+ 1 (check-tree node.left) (check-tree node.right))
      1))

(fn run-binary-trees [requested-max-depth]
  (local minimum-depth 4)
  (local effective-max (math.max (+ minimum-depth 2) requested-max-depth))
  (local stretch-depth (+ effective-max 1))
  (local lines [])

  (table.insert lines
    (string.format "stretch tree of depth %d\t check: %d"
                   stretch-depth
                   (check-tree (make-tree stretch-depth))))

  (local long-lived (make-tree effective-max))

  (for [depth minimum-depth effective-max 2]
    (local iterations (math.floor (^ 2 (+ (- effective-max depth) minimum-depth))))
    (var total 0)
    (for [_ 1 iterations]
      (set total (+ total (check-tree (make-tree depth)))))
    (table.insert lines
      (string.format "%d\t trees of depth %d\t check: %d" iterations depth total)))

  (table.insert lines
    (string.format "long lived tree of depth %d\t check: %d"
                   effective-max
                   (check-tree long-lived)))
  lines)

{: make-tree : check-tree : run-binary-trees}
