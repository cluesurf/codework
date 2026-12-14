(in-package "ACL2")

(defconst *sum-rational* (+ 1/3 1/6))
(defconst *prod-rational* (* 2/3 9/4))

(defthm exact-rational-identities
  (and (rationalp *sum-rational*)
       (equal *sum-rational* 1/2)
       (equal *prod-rational* 3/2)))
