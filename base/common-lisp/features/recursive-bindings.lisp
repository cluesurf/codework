;; LABELS brings each local function name into scope inside its own body.
(defun run-factorial (limit)
  (labels ((factorial (n)
             (if (<= n 1)
                 1
                 (* n (factorial (1- n))))))
    (factorial limit)))

(format t "~A~%" (run-factorial 5))
(format t "~A~%" (run-factorial 0))
