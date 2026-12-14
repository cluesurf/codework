module ImmutabilityDefault exposing (base, count, next)


base : Int
base =
    10


next : Int
next =
    base + 5


increment : Int -> Int
increment current =
    current + 1


-- All bindings in Elm are immutable; state updates return new values.
count : Int
count =
    0
        |> increment
        |> increment
