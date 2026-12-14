module TypeErasure

data Box : (0 a : Type) -> Type where
  MkBox : a -> Box a

intBox : Box Int
intBox = MkBox 1

textBox : Box String
textBox = MkBox "a"

runtimeKind : {0 a : Type} -> Box a -> String
runtimeKind (MkBox _) = "Box"

sameRuntimeBox : Bool
sameRuntimeBox = runtimeKind intBox == runtimeKind textBox
