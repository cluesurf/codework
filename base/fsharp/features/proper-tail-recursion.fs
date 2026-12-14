let rec sumTo (n: int64) (acc: int64) =
    if n <= 0L then acc
    else sumTo (n - 1L) (acc + n)

printfn "%d" (sumTo 100000L 0L)
