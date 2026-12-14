/// <summary>Doubles an integer value.</summary>
/// <param name="n">The integer input to double.</param>
/// <returns>Twice the input value.</returns>
let double (n: int) : int =
    n * 2

printfn "%d" (double 6)
