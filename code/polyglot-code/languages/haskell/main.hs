fibs :: [Integer]
fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

fact :: Integer -> Integer
fact n = product [1 .. n]

main :: IO ()
main = do
  putStrLn "Hello, World! - Rayyan Anwar"
  putStrLn $ "Fibonacci(10): " ++ unwords (map show (take 10 fibs))
  putStrLn $ "Factorial(5): " ++ show (fact 5)
