PowerOfTwo(Exponent : int) : int =
    var Result : int = 1
    for (Step := 1..Exponent):
        set Result *= 2
    Result

Factorial(N : int) : int =
    var Product : int = 1
    for (Step := 2..N):
        set Product *= Step
    Product

RunBigInts() : tuple(int, int) =
    # Verse int grows dynamically beyond 64 bits with exact precision.
    (PowerOfTwo(100), Factorial(30))
