mp def lineTotal (unitPrice : UInt64) (quantity : UInt64) : UInt64 :=
  unitPrice * quantity

-- Verified at compile time; mismatched argument types are rejected statically
#eval lineTotal 15 3 -- 45
