#lang racket

(require racket/sandbox)

(define sandbox-eval
  (parameterize ([sandbox-path-permissions '((read "./config.json"))])
    (make-evaluator 'racket/base #:requires '(racket/tcp))))

(define read-allowed
  (sandbox-eval '(file-exists? "./config.json")))

(define net-blocked
  (with-handlers ([exn:fail? (lambda (e) (exn-message e))])
    (sandbox-eval '(tcp-connect "example.com" 443))))

(displayln read-allowed)
(displayln net-blocked)
