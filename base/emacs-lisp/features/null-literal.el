;;; -*- lexical-binding: t; -*-

(defun display-name (nickname)
  (if (null nickname)
      "guest"
    nickname))

(let ((nickname nil))
  (princ (format "nil -> %s\n" (display-name nickname)))
  (princ (format "Ada -> %s\n" (display-name "Ada")))
  (princ (format "empty-is-null -> %S zero-is-null -> %S\n"
                 (null "")
                 (null 0))))
