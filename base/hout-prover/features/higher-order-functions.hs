applyTwice :: (Int -> Int) -> Int -> Int
applyTwice fn value = fn (fn value)

main :: IO ()
main = print (applyTwice (\x -> x + 3) 4)
