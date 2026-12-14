;; Displaced arrays borrow a contiguous sub-range with zero element copying.
(let* ((items (vector 10 20 30 40 50))
       (middle (make-array 3
                           :displaced-to items
                           :displaced-index-offset 1)))
  (format t "slice: ~A~%" middle)
  (format t "sum:   ~A~%" (reduce #'+ middle)))
