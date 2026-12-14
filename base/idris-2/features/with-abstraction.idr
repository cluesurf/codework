module WithAbstraction

data FilterResult : Bool -> a -> Type where
  Kept : (x : a) -> FilterResult True x
  Dropped : (x : a) -> FilterResult False x

filterProof : (p : a -> Bool) -> (x : a) -> FilterResult (p x) x
filterProof p x with (p x)
  filterProof p x | True = Kept x
  filterProof p x | False = Dropped x

evenFour : FilterResult True Int
evenFour = filterProof (\n => mod n 2 == 0) 4
