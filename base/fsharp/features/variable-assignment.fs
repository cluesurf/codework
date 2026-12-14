let updateScore () =
    let mutable score = 10
    score <- score + 15
    score <- 40
    score

printfn "%d" (updateScore ())
