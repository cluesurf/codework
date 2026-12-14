(in-package "ACL2")

(ld "code.lisp")

(defconst *sample* '(1 4 7))

(assert-event (sorted-p *sample*))
(assert-event (sorted-p (insert-sorted 5 *sample*)))
(assert-event (equal (insert-sorted 5 *sample*) '(1 4 5 7)))
(assert-event (member-p 5 (insert-sorted 5 *sample*)))
(assert-event (member-p 4 (insert-sorted 5 *sample*)))
