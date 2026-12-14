# Left shift, arithmetic right shift, and 32-bit logical right shift
(let (Left (>> -2 3)
      ArithRight (>> 2 -16)
      Unsigned32 (& (+ (hex "100000000") -16) (hex "FFFFFFFF"))
      LogicalRight (>> 2 Unsigned32) )
   (prinl Left " " ArithRight " " LogicalRight) )
(bye)
