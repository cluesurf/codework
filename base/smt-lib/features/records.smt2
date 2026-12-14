(set-logic ALL)
(declare-datatype Book ((mk-book (title String) (pages Int))))
(define-const sicp Book (mk-book "SICP" 657))
(define-fun summary ((book Book)) String
  (str.++ (title book) " (" (str.from_int (pages book)) " pages)"))
(declare-const text String)
(assert (= text (summary sicp)))
(check-sat)
(get-value (text))
