#lang racket

(define (scoped-sum)
  (define scope-custodian (make-custodian))
  (dynamic-wind
   void
   (lambda ()
     (define results (make-channel))
     (define t1
       (parameterize ([current-custodian scope-custodian])
         (thread (lambda () (channel-put results (* 2 21))))))
     (define t2
       (parameterize ([current-custodian scope-custodian])
         (thread (lambda () (channel-put results (+ 1 1))))))
     (define total (+ (channel-get results) (channel-get results)))
     (thread-wait t1)
     (thread-wait t2)
     total)
   (lambda ()
     (custodian-shutdown-all scope-custodian))))

(displayln (scoped-sum))
