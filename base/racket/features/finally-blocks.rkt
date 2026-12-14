#lang racket

(define (run-with-cleanup should-fail? log-box)
  (define (record! entry)
    (set-box! log-box (append (unbox log-box) (list entry))))
  (dynamic-wind
   void
   (lambda ()
     (record! "open")
     (when should-fail?
       (error 'run-with-cleanup "boom")))
   (lambda ()
     (record! "closed"))))

(define ok-log (box '()))
(run-with-cleanup #f ok-log)
(displayln (unbox ok-log))

(define fail-log (box '()))
(with-handlers ([exn:fail? (lambda (_e) (void))])
  (run-with-cleanup #t fail-log))
(displayln (unbox fail-log))
