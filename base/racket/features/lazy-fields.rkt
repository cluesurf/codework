#lang racket

(define compute-count 0)

(struct report (summary-promise))

(define (make-report)
  (report
   (delay
     (set! compute-count (+ compute-count 1))
     "total=42")))

(define (report-summary instance)
  (force (report-summary-promise instance)))

(define item (make-report))
(define before compute-count)
(define first-read (report-summary item))
(define second-read (report-summary item))
(displayln (list before first-read second-read compute-count))
