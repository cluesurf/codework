#lang racket

(require racket/flonum)

(provide multiply-matrices)

(define (multiply-matrices text)
  (define tokens (string-split text))
  (define token-vec (list->vector tokens))
  (define n (inexact->exact (string->number (vector-ref token-vec 0))))
  (define count (* n n))

  (define a (make-flvector count 0.0))
  (define b (make-flvector count 0.0))
  (define c (make-flvector count 0.0))

  (for ([i (in-range count)])
    (flvector-set! a i (real->double-flonum (string->number (vector-ref token-vec (+ 1 i)))))
    (flvector-set! b i (real->double-flonum (string->number (vector-ref token-vec (+ 1 count i))))))

  (for ([i (in-range n)])
    (define i-row (* i n))
    (for ([k (in-range n)])
      (define aik (flvector-ref a (+ i-row k)))
      (define k-row (* k n))
      (for ([j (in-range n)])
        (define idx (+ i-row j))
        (flvector-set! c idx (fl+ (flvector-ref c idx) (fl* aik (flvector-ref b (+ k-row j))))))))

  (define trace-sum
    (for/fold ([acc 0.0]) ([i (in-range n)])
      (fl+ acc (flvector-ref c (+ (* i n) i)))))

  (define total-sum
    (for/fold ([acc 0.0]) ([i (in-range count)])
      (fl+ acc (flvector-ref c i))))

  (define mid (quotient n 2))
  (define c00 (flvector-ref c 0))
  (define cmid (flvector-ref c (+ (* mid n) mid)))
  (define clast (flvector-ref c (- count 1)))

  (values n trace-sum total-sum c00 cmid clast))
