module AnonymousFunctions (makeAdder, addFive) where

{-@ makeAdder :: step:Int -> x:Int -> { v:Int | v == x + step } @-}
makeAdder :: Int -> Int -> Int
makeAdder step = \x -> x + step

addFive :: Int -> Int
addFive = makeAdder 5

main :: IO ()
main = do
  print (addFive 7)
  print (makeAdder 10 3)
