module ExpressionOrientedGrammar (parity) where

parity :: Int -> String
parity n =
  let label = if n `mod` 2 == 0 then "even" else "odd"
  in label

main :: IO ()
main = do
  putStrLn (parity 4)
  putStrLn (parity 7)
