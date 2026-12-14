# Scaled fixed-point arithmetic at 0.01 resolution via (scl 2)
(scl 2)

(let (A 12.50 B 3.75 Unit 10.00)
   (prinl (format (+ A B) *Scl))
   (prinl (format (* Unit 2) *Scl)) )
(bye)
