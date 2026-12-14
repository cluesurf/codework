module ExpressionOriented where

import Clash.Prelude

parityLabel :: Int -> String
parityLabel n =
  let label = if even n then "even" else "odd"
  in label

samples :: (String, String)
samples = (parityLabel 8, parityLabel 7)
