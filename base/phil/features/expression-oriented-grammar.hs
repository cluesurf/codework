module ExpressionOrientedGrammar (parity) where

parity :: Int -> String
parity n =
  let label = if even n then "even" else "odd"
   in label

results :: (String, String)
results = (parity 4, parity 7)
