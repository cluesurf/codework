module RecursiveTypes exposing (IntList(..), samples, sumList)


type IntList
    = Empty
    | Cons Int IntList


sumList : IntList -> Int
sumList items =
    case items of
        Empty ->
            0

        Cons head tail ->
            head + sumList tail


samples : ( Int, Int )
samples =
    ( sumList (Cons 1 (Cons 2 (Cons 3 Empty)))
    , sumList Empty
    )
