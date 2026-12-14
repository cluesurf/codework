;; FTYPE declarations enable compile-time type checks in compilers like SBCL;
;; CHECK-TYPE enforces the exact contract at runtime across all implementations.
(declaim (optimize (safety 3))
         (ftype (function (integer integer) integer) line-total))

(defun line-total (unit-price quantity)
  (check-type unit-price integer)
  (check-type quantity integer)
  (the integer (* unit-price quantity)))

(format t "~A~%" (line-total 15 3))
(handler-case (line-total "15" 3)
  (type-error (err)
    (format t "rejected: ~A~%" (type-of err))))
