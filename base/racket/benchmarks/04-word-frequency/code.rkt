#lang racket

(provide word-frequencies)

(define (ascii-letter? b)
  (or (and (>= b 65) (<= b 90))
      (and (>= b 97) (<= b 122))))

(define (word-frequencies buf top-n)
  (define len (bytes-length buf))
  (define counts (make-hash))
  (define total 0)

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

  (define top
    (for/list ([entry (in-list entries)]
               [_ (in-range top-n)])
      entry))

  (values top total (hash-count counts)))
