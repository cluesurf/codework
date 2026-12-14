makeAdder :: Int -> (Int -> Int)
makeAdder step = \x -> x + step

addFive :: Int -> Int
addFive = makeAdder 5

main :: IO ()
main = print (addFive 7)
