(in-package "ACL2")

;; In ACL2, (floor x y) rounds toward negative infinity and returns one
;; integer quotient, while (truncate x y) rounds toward zero.
(defthm floor-vs-truncate
  (and (equal (floor 7 2) 3)
       (equal (floor -7 2) -4)
       (equal (floor -7 -2) 3)
       (equal (truncate -7 2) -3)))
