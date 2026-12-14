# Prefix operator application without precedence ambiguity
(de computeScaled (A B C)
   (* (+ A B) C) )

(prinl (computeScaled 3 4 5))
(bye)
