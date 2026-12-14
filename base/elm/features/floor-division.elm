module FloorDivision exposing (floorDiv, samples, truncated)


-- Elm's `(//)` truncates toward zero (-7 // 2 == -3), whereas `floor`
-- rounds quotients toward negative infinity (-4).
floorDiv : Int -> Int -> Int
floorDiv dividend divisor =
    floor (toFloat dividend / toFloat divisor)


truncated : Int
truncated =
    (-7) // 2


samples : ( Int, Int, Int )
samples =
    ( floorDiv 7 2
    , floorDiv (-7) 2
    , floorDiv (-7) (-2)
    )
