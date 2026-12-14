module ExpressionOrientedGrammar (parity) where

parity :: Int -> String
parity n =
  let label = if even n then "even" else "odd"
   in label

main :: IO ()
main = do
  putStrLn (parity 4)
  putStrLn (parity 7)
