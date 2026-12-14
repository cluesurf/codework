# Conditional expression yields its value directly into a binding
(de parityLabel (N)
   (let Label (if (=0 (% N 2)) "even" "odd")
      Label ) )

(prinl (parityLabel 4) " " (parityLabel 7))
(bye)
