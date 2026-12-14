; Host C embedding via Chibi-Scheme C API (<chibi/eval.h>):
;   sexp ctx = sexp_make_eval_context(NULL, NULL, NULL, 0, 0);
;   sexp_load_standard_env(ctx, NULL, SEXP_SEVEN);
;   sexp value = sexp_eval_string(ctx, "(* 6 7)", -1, NULL);
;   long result = sexp_unbox_fixnum(value);
;   sexp_destroy_context(ctx);
(import (scheme base)
        (scheme eval)
        (scheme read)
        (scheme write))

(define (host-run-script source)
  (let ((expression (read (open-input-string source))))
    (eval expression (environment '(scheme base)))))

(display (host-run-script "(* 6 7)"))
(newline)
