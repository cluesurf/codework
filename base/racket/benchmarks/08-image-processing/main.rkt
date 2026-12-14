#lang racket

(require racket/flonum)

(define (parse-p6-header raw)
  (define len (bytes-length raw))
  (define i 0)
  (define tokens '())
  (define (ws? b) (or (= b 32) (= b 9) (= b 10) (= b 13)))
  (let loop ()
    (when (and (< (length tokens) 4) (< i len))
      (let skip-ws ()
        (when (and (< i len) (ws? (bytes-ref raw i)))
          (set! i (+ i 1))
          (skip-ws)))
      (cond
        [(and (< i len) (= (bytes-ref raw i) 35))
         (let skip-comment ()
           (when (and (< i len) (not (= (bytes-ref raw i) 10)))
             (set! i (+ i 1))
             (skip-comment)))
         (loop)]
        [else
         (define start i)
         (let scan ()
           (when (and (< i len)
                      (not (ws? (bytes-ref raw i)))
                      (not (= (bytes-ref raw i) 35)))
             (set! i (+ i 1))
             (scan)))
         (when (> i start)
           (set! tokens (cons (bytes->string/latin-1 (subbytes raw start i)) tokens)))
         (loop)])))
  (define toks (reverse tokens))
  (unless (and (= (length toks) 4) (string=? (car toks) "P6"))
    (error "Invalid P6 header"))
  (define w (string->number (cadr toks)))
  (define h (string->number (caddr toks)))
  (define maxval (string->number (cadddr toks)))
  (unless (and w h (= maxval 255))
    (error "Unsupported P6 dimensions or maxval"))
  (values w h (+ i 1)))

(define (parallel-rows height workers proc)
  (define w (min workers height))
  (if (<= w 1)
      (proc 0 height)
      (let* ([chunk (quotient (+ height w -1) w)]
             [threads
              (for/list ([t (in-range w)]
                         #:do [(define y0 (* t chunk))
                               (define y1 (min height (* (+ t 1) chunk)))]
                         #:when (< y0 y1))
                (thread (lambda () (proc y0 y1))))])
        (for-each thread-wait threads))))

(define (clamp-int v lo hi)
  (if (< v lo) lo (if (> v hi) hi v)))

(define args (current-command-line-arguments))
(when (< (vector-length args) 4)
  (fprintf (current-error-port) "Usage: racket main.rkt <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n")
  (exit 1))

(define input-ppm (vector-ref args 0))
(define output-pgm (vector-ref args 1))
(define out-w (inexact->exact (string->number (vector-ref args 2))))
(define out-h (inexact->exact (string->number (vector-ref args 3))))
(define workers
  (if (> (vector-length args) 4)
      (max 1 (inexact->exact (or (string->number (vector-ref args 4)) 1)))
      1))

(define raw (file->bytes input-ppm))
(define-values (in-w in-h data-offset) (parse-p6-header raw))

(define in-count (* in-w in-h))
(define gray (make-flvector in-count 0.0))
(for ([i (in-range in-count)])
  (define p (+ data-offset (* i 3)))
  (define r (exact->inexact (bytes-ref raw p)))
  (define g (exact->inexact (bytes-ref raw (+ p 1))))
  (define b (exact->inexact (bytes-ref raw (+ p 2))))
  (flvector-set! gray i (+ (* 0.299 r) (* 0.587 g) (* 0.114 b))))

(define out-count (* out-w out-h))
(define resized (make-flvector out-count 0.0))
(define in-w-1 (max 1 (- in-w 1)))
(define in-h-1 (max 1 (- in-h 1)))
(define out-w-1 (max 1 (- out-w 1)))
(define out-h-1 (max 1 (- out-h 1)))

(parallel-rows
 out-h
 workers
 (lambda (y-start y-end)
   (for ([dy (in-range y-start y-end)])
     (define sy (if (> out-h 1) (/ (* (exact->inexact dy) (- in-h 1)) (- out-h 1)) 0.0))
     (define y0 (inexact->exact (floor sy)))
     (define y1 (min (+ y0 1) (- in-h 1)))
     (define fy (- sy (exact->inexact y0)))
     (define row0 (* y0 in-w))
     (define row1 (* y1 in-w))
     (define out-row (* dy out-w))
     (for ([dx (in-range out-w)])
       (define sx (if (> out-w 1) (/ (* (exact->inexact dx) (- in-w 1)) (- out-w 1)) 0.0))
       (define x0 (inexact->exact (floor sx)))
       (define x1 (min (+ x0 1) (- in-w 1)))
       (define fx (- sx (exact->inexact x0)))
       (define v00 (flvector-ref gray (+ row0 x0)))
       (define v10 (flvector-ref gray (+ row0 x1)))
       (define v01 (flvector-ref gray (+ row1 x0)))
       (define v11 (flvector-ref gray (+ row1 x1)))
       (define blended
         (+ (* (- 1.0 fx) (- 1.0 fy) v00)
            (* fx (- 1.0 fy) v10)
            (* (- 1.0 fx) fy v01)
            (* fx fy v11)))
       (flvector-set! resized (+ out-row dx) blended)))))

(define weights #(1.0 4.0 6.0 4.0 1.0))
(define blurred (make-flvector out-count 0.0))

(parallel-rows
 out-h
 workers
 (lambda (y-start y-end)
   (for ([y (in-range y-start y-end)])
     (define out-row (* y out-w))
     (for ([x (in-range out-w)])
       (define acc 0.0)
       (for ([ky (in-range -2 3)])
         (define sy (clamp-int (+ y ky) 0 (- out-h 1)))
         (define wy (vector-ref weights (+ ky 2)))
         (define src-row (* sy out-w))
         (for ([kx (in-range -2 3)])
           (define sx (clamp-int (+ x kx) 0 (- out-w 1)))
           (define wx (vector-ref weights (+ kx 2)))
           (set! acc (+ acc (* (flvector-ref resized (+ src-row sx)) wy wx)))))
       (flvector-set! blurred (+ out-row x) (/ acc 256.0))))))

(define edges (make-flvector out-count 0.0))

(parallel-rows
 out-h
 workers
 (lambda (y-start y-end)
   (for ([y (in-range y-start y-end)])
     (define ym1 (* (clamp-int (- y 1) 0 (- out-h 1)) out-w))
     (define y0 (* y out-w))
     (define yp1 (* (clamp-int (+ y 1) 0 (- out-h 1)) out-w))
     (for ([x (in-range out-w)])
       (define xm1 (clamp-int (- x 1) 0 (- out-w 1)))
       (define xp1 (clamp-int (+ x 1) 0 (- out-w 1)))
       (define gx
         (+ (- (flvector-ref blurred (+ ym1 xm1)))
            (flvector-ref blurred (+ ym1 xp1))
            (* -2.0 (flvector-ref blurred (+ y0 xm1)))
            (* 2.0 (flvector-ref blurred (+ y0 xp1)))
            (- (flvector-ref blurred (+ yp1 xm1)))
            (flvector-ref blurred (+ yp1 xp1))))
       (define gy
         (+ (- (flvector-ref blurred (+ ym1 xm1)))
            (* -2.0 (flvector-ref blurred (+ ym1 x)))
            (- (flvector-ref blurred (+ ym1 xp1)))
            (flvector-ref blurred (+ yp1 xm1))
            (* 2.0 (flvector-ref blurred (+ yp1 x)))
            (flvector-ref blurred (+ yp1 xp1))))
       (flvector-set! edges (+ y0 x) (sqrt (+ (* gx gx) (* gy gy))))))))

(define min-v +inf.0)
(define max-v -inf.0)
(for ([i (in-range out-count)])
  (define v (flvector-ref edges i))
  (when (< v min-v) (set! min-v v))
  (when (> v max-v) (set! max-v v)))

(define out-bytes (make-bytes out-count 0))
(define span (- max-v min-v))
(define actual-min 255)
(define actual-max 0)
(define actual-sum 0)

(for ([i (in-range out-count)])
  (define px
    (if (< span 1e-12)
        0
        (clamp-int (inexact->exact (floor (+ (/ (* (- (flvector-ref edges i) min-v) 255.0) span) 0.5))) 0 255)))
  (bytes-set! out-bytes i px)
  (when (< px actual-min) (set! actual-min px))
  (when (> px actual-max) (set! actual-max px))
  (set! actual-sum (+ actual-sum px)))

(define header (string->bytes/latin-1 (format "P5\n~a ~a\n255\n" out-w out-h)))
(call-with-output-file output-pgm
  #:exists 'replace
  (lambda (port)
    (write-bytes header port)
    (write-bytes out-bytes port)))

(define mean (/ (exact->inexact actual-sum) out-count))
(printf "dimensions ~ax~a min ~a max ~a mean ~a sum ~a\n"
        out-w out-h actual-min actual-max (real->decimal-string mean 4) actual-sum)
