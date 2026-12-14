#lang racket

(require racket/stxparam
         (for-syntax racket/base))

(define-syntax-parameter current-it
  (lambda (stx)
    (raise-syntax-error #f "invalid outside while-it" stx)))

(define-syntax-rule (while-it cond-expr body ...)
  (let loop ()
    (define val cond-expr)
    (when val
      (syntax-parameterize ([current-it (make-rename-transformer #'val)])
        body ...)
      (loop))))

(define queue (box '(4 5 #f)))
(define (next-value)
  (define items (unbox queue))
  (set-box! queue (cdr items))
  (car items))

(define collected '())
(while-it (next-value)
  (set! collected (append collected (list current-it))))
(displayln collected)
