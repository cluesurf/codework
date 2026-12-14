(define is-ready #t)
(define has-error #f)

; Distinct boolean literals #t and #f with logical not, and, or
(define can-run (and is-ready (not has-error)))
(define blocked (or (not is-ready) has-error))
(define is-bool-one (boolean? 1))

(run* (q)
  (== q (list can-run blocked is-bool-one)))
; => ((#t #f #f))
