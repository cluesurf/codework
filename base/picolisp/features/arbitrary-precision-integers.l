# Arbitrary-precision bignum arithmetic with zero overflow
(de factorial (N)
   (let Acc 1
      (for I N (setq Acc (* Acc I)))
      Acc ) )

(prinl (** 2 100))
(prinl (factorial 30))
(bye)
