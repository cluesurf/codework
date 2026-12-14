#lang racket

;; Host C embedding with Racket CS (`racketcs.h` + `libracketcs.a`):
;;   racket_boot(&boot_args);
;;   racket_namespace_require(Sstring_to_symbol("racket/base"));
;;   ptr expr = Scons(Sstring_to_symbol("*"), Scons(Sfixnum(6), Scons(Sfixnum(7), Snil)));
;;   long value = Sinteger_value(racket_eval(expr));

(define (host-run-script source)
  (define cust (make-custodian))
  (dynamic-wind
   void
   (lambda ()
     (parameterize ([current-custodian cust])
       (define ns (make-base-namespace))
       (eval (read (open-input-string source)) ns)))
   (lambda ()
     (custodian-shutdown-all cust))))

(displayln (host-run-script "(* 6 7)"))
