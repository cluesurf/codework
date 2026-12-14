let computeFactorial input =
    let rec factorial n =
        if n <= 1 then 1 else n * factorial (n - 1)
    factorial input

printfn "%d" (computeFactorial 5)
printfn "%d" (computeFactorial 0)
