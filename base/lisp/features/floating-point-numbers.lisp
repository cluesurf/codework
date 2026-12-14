(defun circle-area (radius)
  (* 3.141592653589793d0 radius radius))

(let ((area (circle-area 2.5d0)))
  #+sbcl
  (sb-int:with-float-traps-masked (:divide-by-zero :invalid)
    (let ((inf (/ 1.0d0 0.0d0))
          (nan (/ 0.0d0 0.0d0)))
      (list area inf (/= nan nan))))
  #-sbcl
  (list area))
