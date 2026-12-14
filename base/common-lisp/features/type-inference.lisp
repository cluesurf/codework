;; Optimizing compilers like SBCL infer local binding types from initializers
;; without requiring redundant type annotations.
(defun sum-doubled (items)
  (let* ((doubled (mapcar (lambda (x) (* x 2)) items))
         (total (reduce #'+ doubled :initial-value 0)))
    total))

(format t "~A~%" (sum-doubled '(1 2 3)))
