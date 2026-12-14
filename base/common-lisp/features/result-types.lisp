;; Tagged cons cells model Ok/Err result values without throwing exceptions.
(defun ok (value) (cons :ok value))
(defun err (message) (cons :err message))

(defun parse-port (text)
  (handler-case
      (let ((port (parse-integer text)))
        (if (<= 1 port 65535)
            (ok port)
            (err "out of range")))
    (parse-error () (err "invalid port"))))

(dolist (sample '("8080" "0" "abc"))
  (let ((result (parse-port sample)))
    (ecase (car result)
      (:ok  (format t "~S -> Ok(~A)~%" sample (cdr result)))
      (:err (format t "~S -> Err(~S)~%" sample (cdr result))))))
