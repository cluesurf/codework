(import (chezscheme))

(define-record-type node
  (fields value (mutable next)))

(define tail (make-node "tail" #f))
(define middle (make-node "middle" tail))
(define head (make-node "head" middle))

(define weak-orphan
  (let ((orphan-a (make-node "orphan-a" #f))
        (orphan-b (make-node "orphan-b" #f)))
    (node-next-set! orphan-a orphan-b)
    (node-next-set! orphan-b orphan-a)
    (weak-cons orphan-a '())))

(collect (collect-maximum-generation))

(display (node-value (node-next (node-next head))))
(newline)
(display (bwp-object? (car weak-orphan)))
(newline)
