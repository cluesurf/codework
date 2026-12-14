module AnonymousFunctions (makeAdder, addFive) where

makeAdder :: Int -> (Int -> Int)
makeAdder step = \x -> x + step

addFive :: Int -> Int
addFive = makeAdder 5

main :: IO ()
main = do
  print (addFive 7)
  print (makeAdder 10 3)
