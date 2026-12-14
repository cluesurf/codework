# Inline cond expression produces the selected branch value
(de tempTier (Temp)
   (let Tier
      (cond
         ((>= Temp 30) "hot")
         ((>= Temp 15) "mild")
         (T "cold") )
      Tier ) )

(prinl (tempTier 32) " " (tempTier 20) " " (tempTier 5))
(bye)
