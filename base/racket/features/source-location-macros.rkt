#lang racket

(require (for-syntax racket/base))

(define-syntax (log-here stx)
  (define source (or (syntax-source stx) "unknown"))
  (define line (or (syntax-line stx) 0))
  (datum->syntax stx (format "~a:~a" source line)))

(displayln (log-here))
