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
         (stretch-depth (+ effective-max 1)))
    (let ((stretch (make-tree stretch-depth)))
      (printf "stretch tree of depth ~a\t check: ~a\n"
              stretch-depth
              (check-tree stretch)))
    (let ((long-lived (make-tree effective-max)))
      (let loop-depth ((depth min-depth))
        (when (<= depth effective-max)
          (let ((iterations (bitwise-arithmetic-shift-left 1 (+ (- effective-max depth) min-depth))))
            (let loop-iter ((i 0) (total 0))
              (if (= i iterations)
                  (printf "~a\t trees of depth ~a\t check: ~a\n"
                          iterations depth total)
                  (loop-iter (+ i 1) (+ total (check-tree (make-tree depth)))))))
          (loop-depth (+ depth 2))))
      (printf "long lived tree of depth ~a\t check: ~a\n"
              effective-max
              (check-tree long-lived)))))

(let* ((args (cdr (command-line)))
       (max-depth (if (null? args) 14 (string->number (car args)))))
  (run-trees max-depth)
  (flush-output-port (current-output-port)))
