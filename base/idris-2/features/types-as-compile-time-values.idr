module TypesAsCompileTimeValues

record PairRecord (t : Type) where
  constructor MkPairRecord
  first : t
  second : t

PairOf : Type -> Type
PairOf t = PairRecord t

intPair : PairOf Int32
intPair = MkPairRecord 4 9

pairSum : Int32
pairSum = intPair.first + intPair.second

boolPair : PairOf Bool
boolPair = MkPairRecord True False
