module DocumentationComments exposing (double, sample)

{-| Arithmetic helpers documented with Elm doc comments.

@docs double, sample

-}


{-| Multiply an integer parameter `n` by two and return the doubled integer.

    double 6 == 12

-}
double : Int -> Int
double n =
    n * 2


{-| Sample call verifying `double 6` produces `12`.
-}
sample : Int
sample =
    double 6
