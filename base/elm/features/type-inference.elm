module TypeInference exposing (sumDoubled)


sumDoubled : Int
sumDoubled =
    let
        numbers =
            [ 1, 2, 3 ]

        doubled =
            List.map (\n -> n * 2) numbers

        total =
            List.sum doubled
    in
    total
