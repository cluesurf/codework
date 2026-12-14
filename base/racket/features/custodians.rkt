#lang racket

(define (shutdown-session)
  (define session-custodian (make-custodian))
  (define target (find-system-path 'exec-file))
  (define-values (handle-1 handle-2)
    (parameterize ([current-custodian session-custodian])
      (values (open-input-file target)
              (open-input-file target))))
  (custodian-shutdown-all session-custodian)
  (list (port-closed? handle-1)
        (port-closed? handle-2)))

(displayln (shutdown-session))
