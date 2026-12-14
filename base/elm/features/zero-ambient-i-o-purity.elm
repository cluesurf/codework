module ZeroAmbientIOPurity exposing (normalizeName, sample)


-- Elm provides no ambient primitives to read the clock, filesystem, or
-- environment inside a pure module; every call is deterministic.
normalizeName : String -> String
normalizeName raw =
    raw
        |> String.trim
        |> String.toLower


sample : String
sample =
    normalizeName " Ada "
