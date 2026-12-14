(defun parse-positive (text)
  (let ((n (convert text <integer>)))
    (if (> n 0)
        n
        (error "expected positive integer: ~A" text))))

(defun safe-parse-positive (text)
  (block handled
    (with-handler (lambda (c)
                    (return-from handled 0))
      (parse-positive text))))

(format (standard-output) "~D ~D~%"
        (safe-parse-positive "-4")
        (safe-parse-positive "12"))
