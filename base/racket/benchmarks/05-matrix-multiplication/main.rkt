#lang racket

(require racket/flonum)

(define args (current-command-line-arguments))
(when (< (vector-length args) 1)
  (fprintf (current-error-port) "Usage: racket main.rkt <input_file>\n")
  (exit 1))

(define input-path (vector-ref args 0))
(define tokens (string-split (file->string input-path)))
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

(define (fmt x)
  (real->decimal-string (if (< (abs x) 1e-12) 0.0 x) 6))

(printf "size ~a\n" n)
(printf "trace ~a\n" (fmt trace-sum))
(printf "sum ~a\n" (fmt total-sum))
(printf "corners ~a ~a ~a\n" (fmt c00) (fmt cmid) (fmt clast))
