;;; -*- lexical-binding: t; -*-

(defun parse-or-default (text fallback)
  (condition-case nil
      (let ((value (car (read-from-string text))))
        (if (integerp value)
            value
          (error "Not an integer: %s" text)))
    (error fallback)))

(princ (format "%d\n" (parse-or-default "42" 0)))
(princ (format "%d\n" (parse-or-default "bad" 0)))
