#lang racket

(require "code.rkt")

(define args (current-command-line-arguments))
(when (< (vector-length args) 3)
  (fprintf (current-error-port) "Usage: racket test.rkt <base_url> <jobs_file> <concurrency>\n")
  (exit 1))

(define-values (host port) (parse-base-url (vector-ref args 0)))
(define jobs-path (vector-ref args 1))
(define concurrency
  (let ([parsed (string->number (vector-ref args 2))])
    (if (and parsed (exact-integer? parsed) (>= parsed 1)) parsed 1)))

(define jobs-list
  (for/list ([raw (in-list (file->lines jobs-path))]
             #:do [(define line (string-trim raw))]
             #:when (and (> (string-length line) 0)
                         (not (char=? (string-ref line 0) #\#)))
             #:do [(define parts (string-split line))]
             #:when (>= (length parts) 2))
    (cons (car parts) (or (string->number (cadr parts)) 1))))

(define sorted (run-concurrent-jobs host port (list->vector jobs-list) concurrency))

(define ok-count 0)
(define fail-count 0)
(define checksum 0)

(for ([res (in-list sorted)])
  (define id (car res))
  (define kind (cadr res))
  (case kind
    [(ok)
     (define val (caddr res))
     (set! ok-count (+ ok-count 1))
     (set! checksum (+ checksum val))
     (printf "~a ok ~a\n" id val)]
    [(http-error)
     (set! fail-count (+ fail-count 1))
     (printf "~a http_error ~a\n" id (caddr res))]
    [else
     (set! fail-count (+ fail-count 1))
     (printf "~a timeout\n" id)]))

(printf "completed ~a failed ~a checksum ~a\n" ok-count fail-count checksum)
