module ScopeExtrusionByClosure (makeAdder) where

makeAdder :: Int -> (Int -> Int)
makeAdder offset = \value -> value + offset

main :: IO ()
main = do
  let addSeven = makeAdder 7
      addTen = makeAdder 10
  print (addSeven 5)
  print (addTen 5)
