#lang racket

(define args (current-command-line-arguments))
(when (< (vector-length args) 1)
  (fprintf (current-error-port) "Usage: racket main.rkt <input_file> [top_n]\n")
  (exit 1))

(define input-path (vector-ref args 0))
(define top-n
  (if (> (vector-length args) 1)
      (let ([parsed (string->number (vector-ref args 1))])
        (if (and parsed (exact-integer? parsed) (>= parsed 0)) parsed 10))
      10))

(define buf (file->bytes input-path))
(define len (bytes-length buf))
(define counts (make-hash))
(define total 0)

(define (ascii-letter? b)
  (or (and (>= b 65) (<= b 90))
      (and (>= b 97) (<= b 122))))

(define (flush-word start end)
  (when (>= start 0)
    (define wlen (- end start))
    (define word-bytes (make-bytes wlen))
    (for ([k (in-range wlen)])
      (define b (bytes-ref buf (+ start k)))
      (bytes-set! word-bytes k (if (<= b 90) (+ b 32) b)))
    (define word (bytes->string/latin-1 word-bytes))
    (hash-update! counts word add1 0)
    (set! total (+ total 1))))

(define start -1)
(for ([i (in-range len)])
  (define b (bytes-ref buf i))
  (if (ascii-letter? b)
      (when (< start 0)
        (set! start i))
      (when (>= start 0)
        (flush-word start i)
        (set! start -1))))
(flush-word start len)

(define entries
  (sort (hash->list counts)
        (lambda (a b)
          (or (> (cdr a) (cdr b))
              (and (= (cdr a) (cdr b))
                   (string<? (car a) (car b)))))))

(for ([entry (in-list entries)]
      [_ (in-range top-n)])
  (printf "~a ~a\n" (car entry) (cdr entry)))
(printf "total ~a unique ~a\n" total (hash-count counts))
