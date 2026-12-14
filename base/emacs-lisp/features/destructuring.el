;;; -*- lexical-binding: t; -*-
(require 'cl-lib)

(cl-defstruct (point (:constructor make-point (x y)))
  x y)

(let ((point-value (make-point 3 4))
      (entry '("Ada" 42)))
  (pcase-let (((cl-struct point x y) point-value)
              (`(,name ,score) entry))
    (princ (format "x=%d y=%d name=%s score=%d\n" x y name score))))
