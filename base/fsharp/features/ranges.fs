let sumEvenRange startValue stopValue stepValue =
    [ startValue .. stepValue .. stopValue ] |> List.sum

printfn "%d" (sumEvenRange 2 10 2)
