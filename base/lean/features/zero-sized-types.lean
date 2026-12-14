-- `Prop` fields occupy 0 bytes at runtime because Lean erases all proofs during compilation.
inductive Verified : Prop where
  | mk

structure Token where
  value : Nat
  verified : Verified

def verifyToken (token : Token) : Nat :=
  token.value

def tokenValue : Nat :=
  verifyToken { value := 7, verified := Verified.mk }
