module ScopeExtrusionByClosure (makeAdder) where

{-@ makeAdder :: offset:Int -> value:Int -> { v:Int | v == value + offset } @-}
makeAdder :: Int -> Int -> Int
makeAdder offset =
  let captured = offset
   in \value -> value + captured

main :: IO ()
main = do
  let addSeven = makeAdder 7
      addTen   = makeAdder 10
  print (addSeven 5)
  print (addTen 5)
