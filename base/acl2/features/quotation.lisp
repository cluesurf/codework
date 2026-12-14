(in-package "ACL2")

(defconst *form* '(+ 1 2))

(defthm quotation-preserves-structure
  (and (equal *form* (list '+ 1 2))
       (equal (len *form*) 3)
       (eq (car *form*) '+)
       (not (equal *form* 3))))
