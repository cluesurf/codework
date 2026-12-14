\version "2.24.0"

#(define catalog
  '(catalog (@ (version "1"))
    (book (@ (id "b1"))
      (title "Signals"))))

#(let* ((book (caddr catalog))
        (book-id (cadr (assoc 'id (cdadr book))))
        (title (cadr (caddr book))))
  (ly:message "id=~a title=~a" book-id title))
