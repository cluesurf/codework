-- Generate API documentation JSON with Elm's built-in doc extractor:
--   elm make --docs=docs.json
module BuiltInDocumentationGenerator exposing (addTax, sample)

{-| Pricing utilities for tax calculation.

@docs addTax, sample

-}


{-| Apply a fractional tax `rate` to `price` and return the taxed total.

    addTax 100.0 0.08 == 108.0

-}
addTax : Float -> Float -> Float
addTax price rate =
    price * (1.0 + rate)


{-| Example price with 8 percent tax applied.
-}
sample : Float
sample =
    addTax 100.0 0.08
