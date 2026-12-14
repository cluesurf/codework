let scores =
    Map [ "ada", 95; "lin", 88; "sam", 91 ]
    |> Map.add "lin" 92

printfn "%d" scores["lin"]
printfn "%d" scores["ada"]
