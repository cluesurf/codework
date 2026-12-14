# Trailing @ parameter collects arbitrary arguments via (rest)
(de sumAll @
   (apply + (rest)) )

(prinl (sumAll 1 2 3 4))
(bye)
