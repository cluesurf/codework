-- Pure type signature prevents IO or global mutation at compile time.
squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

main :: IO ()
main = print (squareSum 3 4)
