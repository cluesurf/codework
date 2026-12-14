(in-package "ACL2")

(defun parse-digits (chars acc)
  (declare (xargs :guard (and (character-listp chars) (natp acc))))
  (if (endp chars)
      acc
      (parse-digits (cdr chars)
                    (+ (* acc 10) (- (char-code (car chars)) (char-code #\0))))))

(defun shadowed-pipeline ()
  (let* ((value "42")
         (value (parse-digits (coerce value 'list) 0))
         (value (* value 2)))
    value))

(defthm shadowed-pipeline-returns-84
  (equal (shadowed-pipeline) 84))
