(in-package "ACL2")

;; Lexicographic Cantor ordinal measure omega*(m + 1) + n proves Ackermann
;; terminates even though n increases on the outer recursive call.
(defun ack (m n)
  (declare (xargs :guard (and (natp m) (natp n))
                  :measure (make-ord 1 (+ 1 (nfix m)) (nfix n))
                  :well-founded-relation o<))
  (cond ((zp m) (+ (nfix n) 1))
        ((zp n) (ack (- m 1) 1))
        (t (ack (- m 1) (ack m (- n 1))))))

(defthm ack-sample
  (equal (ack 2 3) 9))
