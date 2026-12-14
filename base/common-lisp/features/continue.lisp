;; Common Lisp emulates continue by exiting a per-iteration named block.
(defun sum-positive (items)
  (let ((total 0))
    (dolist (item items total)
      (block continue
        (when (< item 0)
          (return-from continue))
        (incf total item)))))

(format t "~A~%" (sum-positive '(3 -1 4 -2 5)))
(format t "~A~%" (sum-positive '(-5 -1)))
