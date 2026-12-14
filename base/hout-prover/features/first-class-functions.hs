addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

operations :: [Int -> Int]
operations = [addOne, square]

applyPipeline :: [Int -> Int] -> Int -> Int
applyPipeline fns initial = foldl (\acc fn -> fn acc) initial fns

main :: IO ()
main = print (applyPipeline operations 3)
