module Math =
    let square x = x * x

    module Test =
        let run () =
            assert (square 5 = 25)
            "passed"

printfn "%d" (Math.square 5)
printfn "%s" (Math.Test.run ())
