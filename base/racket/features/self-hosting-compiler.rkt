#lang racket/base

;; Racket CS bootstraps its expander and Chez Scheme compiler in Scheme/Racket:
;;   make cs-bootstrap
;;   raco setup
;;   cmp petite.boot stage3/petite.boot

(define (stage-label stage)
  (format "racket-cs-stage-~a" stage))

(displayln (format "~a == ~a" (stage-label 2) (stage-label 3)))
