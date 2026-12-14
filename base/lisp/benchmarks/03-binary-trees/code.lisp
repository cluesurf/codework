(defun make-tree (depth)
  (if (<= depth 0)
      nil
      (cons (make-tree (1- depth))
            (make-tree (1- depth)))))

(defun check-tree (node)
  (if (null node)
      1
      (+ 1 (check-tree (car node)) (check-tree (cdr node)))))

(defun run-binary-trees (max-depth)
  (let* ((min-depth 4)
         (effective-max (max (+ min-depth 2) max-depth))
         (stretch-depth (1+ effective-max))
         (lines '()))
    (let ((stretch (make-tree stretch-depth)))
      (push (format nil "stretch tree of depth ~D~C check: ~D"
                    stretch-depth #\Tab (check-tree stretch))
            lines))
    (let ((long-lived (make-tree effective-max)))
      (loop for depth from min-depth to effective-max by 2
            do (let ((iterations (ash 1 (+ (- effective-max depth) min-depth)))
                     (total 0))
                 (dotimes (i iterations)
                   (declare (ignore i))
                   (incf total (check-tree (make-tree depth))))
                 (push (format nil "~D~C trees of depth ~D~C check: ~D"
                               iterations #\Tab depth #\Tab total)
                       lines)))
      (push (format nil "long lived tree of depth ~D~C check: ~D"
                    effective-max #\Tab (check-tree long-lived))
            lines))
    (nreverse lines)))
