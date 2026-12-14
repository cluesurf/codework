(deftype TreeNode [left right])

(defn make-tree ^TreeNode [^long depth]
  (if (<= depth 0)
    (TreeNode. nil nil)
    (TreeNode. (make-tree (dec depth)) (make-tree (dec depth)))))

(defn check-tree ^long [^TreeNode node]
  (if (nil? (.left node))
    1
    (+ 1 (check-tree (.left node)) (check-tree (.right node)))))

(let [args (vec *command-line-args*)
      requested-depth (if (>= (count args) 1)
                        (Integer/parseInt (nth args 0))
                        14)
      min-depth 4
      max-depth (Math/max (+ min-depth 2) requested-depth)
      stretch-depth (inc max-depth)
      sb (StringBuilder.)]
  (.append sb (str "stretch tree of depth " stretch-depth "\t check: " (check-tree (make-tree stretch-depth)) "\n"))
  (let [long-lived-tree (make-tree max-depth)]
    (loop [depth min-depth]
      (when (<= depth max-depth)
        (let [iterations (bit-shift-left 1 (+ (- max-depth depth) min-depth))
              check (loop [i 0 acc 0]
                      (if (< i iterations)
                        (recur (inc i) (+ acc (check-tree (make-tree depth))))
                        acc))]
          (.append sb (str iterations "\t trees of depth " depth "\t check: " check "\n"))
          (recur (+ depth 2)))))
    (.append sb (str "long lived tree of depth " max-depth "\t check: " (check-tree long-lived-tree))))
  (println (.toString sb)))
