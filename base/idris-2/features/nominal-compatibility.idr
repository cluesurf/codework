module NominalCompatibility

record Account where
  constructor MkAccount
  id : Int

record Customer where
  constructor MkCustomer
  id : Int

closeAccount : Account -> String
closeAccount account = "closed-" ++ show account.id

closedLabel : String
closedLabel = closeAccount (MkAccount 1)

-- Passing MkCustomer 1 to closeAccount fails with a compile-time type mismatch.
