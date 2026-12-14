;;; -*- lexical-binding: t; -*-
(require 'cl-lib)

(cl-defstruct book
  (title "" :read-only t)
  (pages 0 :read-only t))

(defun summarize-book (item)
  (format "%s (%d pages)" (book-title item) (book-pages item)))

(let ((sicp (make-book :title "SICP" :pages 657)))
  (princ (format "%s\n" (summarize-book sicp))))
