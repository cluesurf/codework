|| Guarded equations evaluate directly to a value without mutable temporaries
label :: [char]
label = "even", if value mod 2 = 0
      = "odd",  otherwise
  where
    value = 7
