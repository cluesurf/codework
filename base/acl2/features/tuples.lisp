(in-package "ACL2")

;; Workaround: fixed-arity lists with a positional recognizer act as tuples.
(defun make-person-tuple (name year)
  (declare (xargs :guard (and (stringp name) (integerp year))))
  (list name year))

(defun person-tuple-p (pair)
  (and (true-listp pair)
       (= (len pair) 2)
       (stringp (first pair))
       (integerp (second pair))))

(defconst *ada-pair* (make-person-tuple "Ada" 1843))

(defthm tuple-access-samples
  (and (person-tuple-p *ada-pair*)
       (equal (first *ada-pair*) "Ada")
       (equal (second *ada-pair*) 1843)))
