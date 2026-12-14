(defstruct (tree-node (:constructor make-tree-node (left right)))
  left
  right)

(defun make-tree (depth)
  (declare (type fixnum depth))
  (if (<= depth 0)
      (make-tree-node nil nil)
      (make-tree-node (make-tree (1- depth))
                      (make-tree (1- depth)))))

(defun check-tree (node)
  (if (null (tree-node-left node))
      1
      (+ 1
         (check-tree (tree-node-left node))
         (check-tree (tree-node-right node)))))

(defun run-trees (max-depth)
  (let* ((min-depth 4)
         (effective-max (max (+ min-depth 2) max-depth))
         (stretch-depth (1+ effective-max))
         (stretch-check (check-tree (make-tree stretch-depth)))
         (long-lived (make-tree effective-max))
         (depths nil))
    (loop for depth fixnum from min-depth to effective-max by 2 do
      (let ((iterations (ash 1 (+ (- effective-max depth) min-depth)))
            (total 0))
        (dotimes (_ iterations)
          (declare (ignore _))
          (incf total (check-tree (make-tree depth))))
        (push (list iterations depth total) depths)))
    (values stretch-depth stretch-check (nreverse depths) effective-max (check-tree long-lived))))
