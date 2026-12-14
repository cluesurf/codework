let sumLargeSquares nums =
    seq {
        for n in nums do
            if n > 2 then
                yield n * n
    }
    |> Seq.sum

printfn "%d" (sumLargeSquares [ 1; 2; 3; 4; 5 ])
