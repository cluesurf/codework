(deftype TreeNode [left right])

(defn make-tree ^TreeNode [^long depth]
  (if (<= depth 0)
    (TreeNode. nil nil)
    (TreeNode. (make-tree (dec depth)) (make-tree (dec depth)))))

(defn check-tree ^long [^TreeNode node]
  (if (nil? (.left node))
    1
    (+ 1 (check-tree (.left node)) (check-tree (.right node)))))

(defn run-binary-trees [^long requested-depth]
  (let [min-depth 4
        max-depth (Math/max (+ min-depth 2) requested-depth)
        stretch-depth (inc max-depth)
        stretch-check (check-tree (make-tree stretch-depth))
        long-lived-tree (make-tree max-depth)
        depths (loop [depth min-depth
                      acc (transient [])]
                 (if (<= depth max-depth)
                   (let [iterations (bit-shift-left 1 (+ (- max-depth depth) min-depth))
                         check (loop [i 0 total 0]
                                 (if (< i iterations)
                                   (recur (inc i) (+ total (check-tree (make-tree depth))))
                                   total))]
                     (recur (+ depth 2)
                            (conj! acc {:iterations iterations :depth depth :check check})))
                   (persistent! acc)))]
    {:stretch-depth stretch-depth
     :stretch-check stretch-check
     :depths depths
     :max-depth max-depth
     :long-lived-check (check-tree long-lived-tree)}))
