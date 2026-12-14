(defstruct book
  (title "" :type string :read-only t)
  (pages 0 :type integer :read-only t))

(defun book-summary (record)
  (format nil "~A (~D pages)" (book-title record) (book-pages record)))

(let ((sicp (make-book :title "SICP" :pages 657)))
  (format t "~S~%" (book-summary sicp)))
