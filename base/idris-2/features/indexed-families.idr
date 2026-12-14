module IndexedFamilies

data Even : Nat -> Type where
  EvZero : Even 0
  EvStep : Even n -> Even (S (S n))

evenFour : Even 4
evenFour = EvStep (EvStep EvZero)

-- No constructor can produce `Even 3`, making `Even 3` statically uninhabited.
