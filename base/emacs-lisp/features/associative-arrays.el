;;; -*- lexical-binding: t; -*-

(defun lookup-updated-score (name)
  (let ((scores (make-hash-table :test 'equal)))
    (puthash "ada" 95 scores)
    (puthash "lin" 88 scores)
    (puthash "sam" 91 scores)
    (puthash "lin" 92 scores)
    (gethash name scores)))

(princ (format "lin=%d ada=%d\n"
               (lookup-updated-score "lin")
               (lookup-updated-score "ada")))
