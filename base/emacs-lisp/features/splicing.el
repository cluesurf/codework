;;; -*- lexical-binding: t; -*-

(let ((middle '(2 3 4))
      (empty nil))
  (princ (format "%S\n" `(1 ,@middle 5)))
  (princ (format "%S\n" `(1 ,@empty 5))))
