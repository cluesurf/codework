(defstruct (book (:constructor make-book (title pages)))
  (title "" :read-only t)
  (pages 0 :read-only t))

(let ((item (make-book "SICP" 657)))
  (format nil "~a (~d pages)" (book-title item) (book-pages item)))
