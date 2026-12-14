; Quasiquote builds a syntax template with an unquoted hole for scale
(define scale 3)
(define template `(* ,scale x))

(define (eval-with-x expr val)
  (let ((fn (eval `(lambda (x) ,expr) (interaction-environment))))
    (fn val)))

(run* (q)
  (== q (list template (eval-with-x template 5))))
; => (((* 3 x) 15))
