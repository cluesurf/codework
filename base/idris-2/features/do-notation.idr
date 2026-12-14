module DoNotation

import Data.String

addParsed : String -> String -> Maybe Int
addParsed left right = do
  x <- parseInteger left
  y <- parseInteger right
  pure (x + y)

validSum : Maybe Int
validSum = addParsed "12" "30"

invalidSum : Maybe Int
invalidSum = addParsed "12" "bad"
