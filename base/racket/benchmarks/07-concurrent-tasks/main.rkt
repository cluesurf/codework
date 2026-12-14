#lang racket

(require net/http-client
         net/uri-codec)

(define (parse-base-url raw)
  (define no-scheme (regexp-replace #rx"^https?://" (string-trim raw "/" #:left? #f) ""))
  (define authority (car (string-split no-scheme "/")))
  (define parts (string-split authority ":"))
  (if (>= (length parts) 2)
      (values (car parts) (or (string->number (cadr parts)) 80))
      (values authority 80)))

(define (run-job host port job-id timeout-ms)
  (define cust (make-custodian))
  (define res-box (box #f))
  (define t
    (parameterize ([current-custodian cust])
      (thread
       (lambda ()
         (with-handlers ([exn:fail? (lambda (_) (set-box! res-box (list job-id 'timeout)))])
           (define path (string-append "/job/" (uri-encode job-id)))
           (define-values (status _headers in-port)
             (http-sendrecv host path #:port port #:headers '("Connection: close")))
           (define body (string-trim (port->string in-port)))
           (close-input-port in-port)
           (define m (regexp-match #rx#"^HTTP/[0-9.]+ +([0-9]+)" status))
           (define code (and m (string->number (bytes->string/latin-1 (cadr m)))))
           (cond
             [(not code) (set-box! res-box (list job-id 'timeout))]
             [(not (= code 200)) (set-box! res-box (list job-id 'http-error code))]
             [else
              (define parsed (string->number body))
              (if (and parsed (exact-integer? parsed))
                  (set-box! res-box (list job-id 'ok parsed))
                  (set-box! res-box (list job-id 'timeout)))]))))))
  (define finished (sync/timeout (/ (max 1 timeout-ms) 1000.0) t))
  (custodian-shutdown-all cust)
  (if finished
      (or (unbox res-box) (list job-id 'timeout))
      (list job-id 'timeout)))

(define args (current-command-line-arguments))
(when (< (vector-length args) 3)
  (fprintf (current-error-port) "Usage: racket main.rkt <base_url> <jobs_file> <concurrency>\n")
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

(define jobs (list->vector jobs-list))
(define job-count (vector-length jobs))
(define results (make-vector job-count #f))
(define next-idx 0)
(define idx-lock (make-semaphore 1))

(define worker-count (min concurrency (max 1 job-count)))
(define workers
  (for/list ([_ (in-range worker-count)])
    (thread
     (lambda ()
       (let loop ()
         (semaphore-wait idx-lock)
         (define idx next-idx)
         (when (< idx job-count)
           (set! next-idx (+ next-idx 1)))
         (semaphore-post idx-lock)
         (when (< idx job-count)
           (define job (vector-ref jobs idx))
           (vector-set! results idx (run-job host port (car job) (cdr job)))
           (loop)))))))

(for-each thread-wait workers)

(define sorted
  (sort (vector->list results)
        (lambda (a b) (string<? (car a) (car b)))))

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
