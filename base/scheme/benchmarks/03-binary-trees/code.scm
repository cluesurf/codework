(define-record-type tree-node
  (fields left right))

(define (make-tree depth)
  (if (<= depth 0)
      (make-tree-node #f #f)
      (make-tree-node (make-tree (- depth 1))
                      (make-tree (- depth 1)))))

(define (check-tree node)
  (let ((left (tree-node-left node)))
    (if (not left)
        1
        (+ 1 (check-tree left) (check-tree (tree-node-right node))))))

(define (run-trees max-depth)
  (let* ((min-depth 4)
         (effective-max (max (+ min-depth 2) max-depth))
         (stretch-depth (+ effective-max 1))
         (stretch-check (check-tree (make-tree stretch-depth)))
         (long-lived (make-tree effective-max))
         (depths
          (let loop-depth ((depth min-depth) (acc '()))
            (if (> depth effective-max)
                (reverse acc)
                (let ((iterations (bitwise-arithmetic-shift-left 1 (+ (- effective-max depth) min-depth))))
                  (let loop-iter ((i 0) (total 0))
                    (if (= i iterations)
                        (loop-depth (+ depth 2) (cons (list iterations depth total) acc))
                        (loop-iter (+ i 1) (+ total (check-tree (make-tree depth)))))))))))
    (values stretch-depth stretch-check depths effective-max (check-tree long-lived))))
