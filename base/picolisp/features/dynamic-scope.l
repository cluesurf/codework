# Dynamic binding resolves Scale from the active caller frame
(setq Scale 2)

(de scaled (Value)
   (* Value Scale) )

(de withScaleTen (Value)
   (let Scale 10
      (scaled Value) ) )

(prinl (withScaleTen 4) " " (scaled 4))
(bye)
