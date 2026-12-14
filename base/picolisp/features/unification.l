# Pilog structural unification solves x, y, and z simultaneously
(be matchPair (@X @Y @Z)
   (equal (pair @X (node 3 @Y)) (pair 10 (node @Z 20))) )

(prinl (solve '((matchPair @X @Y @Z)) (list @X @Y @Z)))
(bye)
