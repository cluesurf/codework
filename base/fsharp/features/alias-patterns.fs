let inspect pair =
    match pair with
    | (x, y) as whole -> (x + y, whole)

printfn "%A" (inspect (3, 7))
printfn "%A" (inspect (0, 5))
