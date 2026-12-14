(in-package "ACL2")

(ld "code.lisp")

(defconst *two* '(succ succ . zero))
(defconst *three* '(succ succ succ . zero))

(assert-event (unary-p *two*))
(assert-event (unary-p *three*))
(assert-event (equal (add-unary *three* 'zero) *three*))
(assert-event (equal (add-unary *two* *three*) (add-unary *three* *two*)))
