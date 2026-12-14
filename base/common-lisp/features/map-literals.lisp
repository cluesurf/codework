;; Common Lisp lacks built-in hash-table literal syntax; a compact helper
;; constructs a key-value map in a single inline expression.
(defun make-map (&rest pairs)
  (let ((table (make-hash-table :test #'equal)))
    (loop for (key val) on pairs by #'cddr
          do (setf (gethash key table) val))
    table))

(let ((ports (make-map "http" 80 "https" 443 "ssh" 22)))
  (format t "https: ~A~%" (gethash "https" ports))
  (format t "ssh:   ~A~%" (gethash "ssh" ports)))
