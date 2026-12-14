;;; -*- lexical-binding: t; -*-

(let ((form '(+ 1 2)))
  (princ (format "form=%S\n" form))
  (princ (format "listp=%S length=%d\n" (listp form) (length form)))
  (princ (format "head=%S symbolp=%S\n"
                 (car form)
                 (symbolp (car form)))))
