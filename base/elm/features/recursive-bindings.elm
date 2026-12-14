module RecursiveBindings exposing (computeFactorial, samples)


computeFactorial : Int -> Int
computeFactorial input =
    let
        factorial : Int -> Int
        factorial n =
            if n <= 1 then
                1

            else
                n * factorial (n - 1)
    in
    factorial input


samples : ( Int, Int )
samples =
    ( computeFactorial 5
    , computeFactorial 0
    )
