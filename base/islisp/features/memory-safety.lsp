; ISLISP enforces bounds-checked vector access and automatic lifetime safety
(defun sum-vector (vec)
  (let ((total 0))
    (for ((i 0 (+ i 1)))
         ((= i (length vec)) total)
      (setq total (+ total (elt vec i))))))

(let* ((nums (vector 10 20 30 40))
       (slice (subseq nums 0 3))
       (slice-sum (sum-vector slice)))
  (setf (elt nums 0) 99)
  (format (standard-output) "slice=~D updated=~D~%" slice-sum (elt nums 0)))
