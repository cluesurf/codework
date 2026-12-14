# Uniform S-expression definition and recursive call
(de factorial (N)
   (if (<= N 1)
      1
      (* N (factorial (- N 1))) ) )

(prinl (factorial 5))
(bye)
