module ZeroSizedTypes

data Verified : Type where
  MkVerified : Verified

record Token where
  constructor MkToken
  value : Int
  0 witness : Verified

verifyToken : Token -> Int
verifyToken (MkToken value _) = value

-- Verified has one 0-arity constructor and is erased at runtime (0 bytes).
tokenValue : Int
tokenValue = verifyToken (MkToken 7 MkVerified)
