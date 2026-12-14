module SequencePatterns exposing (endsSum, samples)


endsSum : List Int -> Int
endsSum items =
    case items of
        [] ->
            0

        [ only ] ->
            only

        first :: rest ->
            case List.reverse rest of
                last :: _ ->
                    first + last

                [] ->
                    first


samples : ( Int, Int, Int )
samples =
    ( endsSum [ 10, 20, 30, 5 ]
    , endsSum [ 9 ]
    , endsSum []
    )
