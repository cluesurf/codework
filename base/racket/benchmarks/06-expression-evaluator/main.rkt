#lang racket

(struct exn:eval exn:fail (kind) #:transparent)

(struct expr-num (value) #:transparent)
(struct expr-var (name) #:transparent)
(struct expr-neg (sub) #:transparent)
(struct expr-bin (op left right) #:transparent)
(struct expr-let (name value body) #:transparent)
(struct expr-call (name args) #:transparent)

(define (fail-eval kind)
  (raise (exn:eval kind (current-continuation-marks) kind)))

(define (tokenize-sexp line)
  (define n (string-length line))
  (let loop ([i 0] [acc '()])
    (if (>= i n)
        (list->vector (reverse acc))
        (let ([ch (string-ref line i)])
          (cond
            [(char-whitespace? ch)
             (loop (+ i 1) acc)]
            [(or (char=? ch #\() (char=? ch #\)))
             (loop (+ i 1) (cons (string ch) acc))]
            [else
             (let scan ([j (+ i 1)])
               (if (and (< j n)
                        (let ([c (string-ref line j)])
                          (and (not (char-whitespace? c))
                               (not (char=? c #\())
                               (not (char=? c #\))))))
                   (scan (+ j 1))
                   (loop j (cons (substring line i j) acc))))])))))

(define (ident-token? tok)
  (regexp-match? #px"^[A-Za-z_][A-Za-z0-9_]*$" tok))

(define (number-token? tok)
  (regexp-match? #px"^-?[0-9]+(?:\\.[0-9]+)?$" tok))

(define (parse-sexp-line line)
  (define tokens (tokenize-sexp line))
  (define len (vector-length tokens))
  (define pos 0)

  (define (next-token)
    (when (>= pos len) (fail-eval 'syntax_error))
    (define t (vector-ref tokens pos))
    (set! pos (+ pos 1))
    t)

  (define (peek-token)
    (if (< pos len) (vector-ref tokens pos) #f))

  (define (parse-expr)
    (define tok (next-token))
    (when (string=? tok ")") (fail-eval 'syntax_error))
    (if (not (string=? tok "("))
        (cond
          [(number-token? tok)
           (expr-num (real->double-flonum (string->number tok)))]
          [(ident-token? tok)
           (expr-var tok)]
          [else
           (fail-eval 'syntax_error)])
        (begin
          (define p (peek-token))
          (when (or (not p) (string=? p ")")) (fail-eval 'syntax_error))
          (define head (next-token))
          (cond
            [(string=? head "let")
             (define name (next-token))
             (unless (ident-token? name) (fail-eval 'syntax_error))
             (define val-expr (parse-expr))
             (define body-expr (parse-expr))
             (define close-tok (next-token))
             (unless (string=? close-tok ")") (fail-eval 'syntax_error))
             (expr-let name val-expr body-expr)]
            [(string=? head "call")
             (define name (next-token))
             (unless (ident-token? name) (fail-eval 'syntax_error))
             (define args
               (let loop ([acc '()])
                 (define tk (peek-token))
                 (cond
                   [(not tk) (fail-eval 'syntax_error)]
                   [(string=? tk ")")
                    (next-token)
                    (reverse acc)]
                   [else
                    (loop (cons (parse-expr) acc))])))
             (expr-call name args)]
            [(member head '("neg" "+" "-" "*" "/"))
             (define args
               (let loop ([acc '()])
                 (define tk (peek-token))
                 (cond
                   [(not tk) (fail-eval 'syntax_error)]
                   [(string=? tk ")")
                    (next-token)
                    (reverse acc)]
                   [else
                    (loop (cons (parse-expr) acc))])))
             (if (string=? head "neg")
                 (if (= (length args) 1)
                     (expr-neg (car args))
                     (fail-eval 'arity_mismatch))
                 (if (= (length args) 2)
                     (expr-bin head (car args) (cadr args))
                     (fail-eval 'arity_mismatch)))]
            [else
             (fail-eval 'syntax_error)]))))

  (define expr (parse-expr))
  (unless (= pos len) (fail-eval 'syntax_error))
  expr)

(define (ensure-finite x)
  (when (or (not (real? x)) (nan? x) (infinite? x))
    (fail-eval 'division_by_zero))
  (real->double-flonum x))

(define (eval-expr expr env)
  (match expr
    [(expr-num v) v]
    [(expr-var name)
     (hash-ref env name (lambda () (fail-eval 'unbound_variable)))]
    [(expr-neg sub)
     (- (eval-expr sub env))]
    [(expr-bin op left right)
     (define l (eval-expr left env))
     (define r (eval-expr right env))
     (define out
       (case op
         [("+") (+ l r)]
         [("-") (- l r)]
         [("*") (* l r)]
         [("/")
          (when (= r 0.0) (fail-eval 'division_by_zero))
          (/ l r)]))
     (ensure-finite out)]
    [(expr-let name val-expr body-expr)
     (define val (eval-expr val-expr env))
     (eval-expr body-expr (hash-set env name val))]
    [(expr-call name arg-exprs)
     (define expected-arity
       (case name
         [("abs") 1]
         [("min" "max" "pow") 2]
         [("clamp") 3]
         [else (fail-eval 'unknown_function)]))
     (unless (= (length arg-exprs) expected-arity)
       (fail-eval 'arity_mismatch))
     (define vals (map (lambda (e) (eval-expr e env)) arg-exprs))
     (define out
       (with-handlers ([exn:fail:contract:divide-by-zero? (lambda (_) (fail-eval 'division_by_zero))])
         (case name
           [("abs") (abs (car vals))]
           [("min") (min (car vals) (cadr vals))]
           [("max") (max (car vals) (cadr vals))]
           [("pow") (expt (car vals) (cadr vals))]
           [("clamp") (min (max (car vals) (cadr vals)) (caddr vals))])))
     (ensure-finite out)]))

(define args (current-command-line-arguments))
(when (< (vector-length args) 1)
  (fprintf (current-error-port) "Usage: racket main.rkt <input_file>\n")
  (exit 1))

(define input-path (vector-ref args 0))
(for ([raw (in-list (file->lines input-path))])
  (define line (string-trim raw))
  (when (and (> (string-length line) 0)
             (not (char=? (string-ref line 0) #\#)))
    (with-handlers ([exn:eval? (lambda (e) (printf "error ~a\n" (exn:eval-kind e)))]
                    [exn:fail? (lambda (_) (displayln "error syntax_error"))])
      (define expr (parse-sexp-line line))
      (define val (eval-expr expr (hash)))
      (define normalized (if (< (abs val) 1e-12) 0.0 val))
      (printf "ok ~a\n" (real->decimal-string normalized 6)))))
