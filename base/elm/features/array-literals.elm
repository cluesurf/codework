module ArrayLiterals exposing (inspectPrimes, primes)


primes : List Int
primes =
    [ 2, 3, 5, 7, 11 ]


inspectPrimes : ( Int, Int, Int )
inspectPrimes =
    let
        first =
            primes |> List.head |> Maybe.withDefault 0

        last =
            primes |> List.reverse |> List.head |> Maybe.withDefault 0
    in
    ( List.length primes, first, last )
