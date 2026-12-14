let oddSquareSum nums =
    nums
    |> Seq.filter (fun n -> n % 2 <> 0)
    |> Seq.map (fun n -> n * n)
    |> Seq.sum

printfn "%d" (oddSquareSum [ 1; 2; 3; 4; 5 ])
