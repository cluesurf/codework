-- Compiling a misspelled variable `totalCout` inside `nextTotal`:
--   -- NAMING ERROR - src/ActionableFixItDiagnostics.elm
--   I cannot find a `totalCout` variable:
--     8|     totalCout + 1
--            ^^^^^^^^^
--   These names seem close though:
--     totalCount
module ActionableFixItDiagnostics exposing (nextTotal, sample)


nextTotal : Int -> Int
nextTotal totalCount =
    totalCount + 1


sample : Int
sample =
    nextTotal 41
