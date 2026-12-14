module PolymorphicRecursion

data Nest : Type -> Type where
  Leaf : a -> Nest a
  Branch : Nest (a, a) -> Nest a

depth : Nest a -> Nat
depth (Leaf _) = 0
depth (Branch nested) = S (depth nested)

shallowDepth : Nat
shallowDepth = depth (Leaf (the Int 1))

nestedDepth : Nat
nestedDepth = depth (Branch (Branch (Leaf ((the Int 1, 2), (3, 4)))))
