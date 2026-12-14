(in-package "ACL2")

(defconst *add-form* '(+ 2 3))
(defconst *mul-form* (cons '* (cdr *add-form*)))

(defun eval-simple-form (form)
  (case-match form
    (('+ a b) (+ a b))
    (('* a b) (* a b))
    (& 0)))

(defthm homoiconic-transform-evaluates-to-6
  (and (eq (car *add-form*) '+)
       (equal *mul-form* '(* 2 3))
       (equal (eval-simple-form *mul-form*) 6)))
