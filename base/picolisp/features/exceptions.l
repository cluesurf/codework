# Throw and catch non-local control transfers
(de parsePositive (Text)
   (let N (format Text)
      (if (and N (> N 0))
         N
         (throw 'invalid "non-positive") ) ) )

(de parseWithFallback (Text)
   (let Res (catch 'invalid (parsePositive Text))
      (if (num? Res) Res 0) ) )

(prinl (parseWithFallback "-4") " " (parseWithFallback "12"))
(bye)
