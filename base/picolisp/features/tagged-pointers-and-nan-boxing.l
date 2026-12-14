# Encode and decode NaN-boxed 32-bit int and IEEE-754 double words
(setq IntTag (hex "7FF9000000000000"))
(setq TagMask (hex "FFFF000000000000"))
(setq PayloadMask (hex "FFFFFFFF"))

(de boxInt (N) (| IntTag (& N PayloadMask)))
(de isInt? (Word) (= (& Word TagMask) IntTag))
(de unboxInt (Word) (& Word PayloadMask))

(let (IntWord (boxInt 42)
      DoubleWord (hex "400C000000000000") )
   (prinl (isInt? IntWord) " " (unboxInt IntWord))
   (prinl (isInt? DoubleWord) " " (hex DoubleWord)) )
(bye)
