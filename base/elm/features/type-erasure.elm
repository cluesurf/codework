module TypeErasure exposing (Box(..), sameRuntimeBox)


type Box a
    = Box a


-- Type parameter `a` is erased during compilation to JavaScript; both boxes
-- share the single runtime `Box` constructor tag with zero type metadata.
boxTag : Box a -> String
boxTag (Box _) =
    "Box"


sameRuntimeBox : Bool
sameRuntimeBox =
    let
        intBox : Box Int
        intBox =
            Box 1

        stringBox : Box String
        stringBox =
            Box "a"
    in
    boxTag intBox == boxTag stringBox
