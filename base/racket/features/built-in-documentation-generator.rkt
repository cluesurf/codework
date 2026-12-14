#lang at-exp racket

;; Generate HTML API reference with Racket's built-in Scribble tool:
;;   raco scribble --html manual.scrbl

(require scribble/srcdoc
         (for-doc racket/base scribble/manual))

(provide
 (proc-doc/names
  add-tax (-> real? real? real?) (price rate) ()
  @{Returns @racket[price] increased by tax @racket[rate].}))

(define (add-tax price rate)
  (* price (+ 1 rate)))

(displayln (add-tax 100 0.08))
