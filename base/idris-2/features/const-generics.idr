module ConstGenerics

data FixedVec : Nat -> Type -> Type where
  Nil : FixedVec 0 a
  (::) : a -> FixedVec n a -> FixedVec (S n) a

safeHead : FixedVec (S n) a -> a
safeHead (x :: _) = x

vecLen : {n : Nat} -> FixedVec n a -> Nat
vecLen _ = n

sample : FixedVec 3 Int
sample = [1, 2, 3]

firstItem : Int
firstItem = safeHead sample

sampleLength : Nat
sampleLength = vecLen sample
