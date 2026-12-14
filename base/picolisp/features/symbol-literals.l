# Interned symbols compared by pointer identity with ==
(let (Left 'ready Right 'ready Other 'paused)
   (prinl (== Left Right))
   (prinl (== Left Other)) )
(bye)
