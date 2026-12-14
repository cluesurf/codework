# Bitwise AND, OR, XOR, and 4-bit masked NOT
(let (MaskA (bin "1100") MaskB (bin "1010"))
   (prinl (& MaskA MaskB))
   (prinl (| MaskA MaskB))
   (prinl (x| MaskA MaskB))
   (prinl (& (x| MaskA 15) 15)) )
(bye)
