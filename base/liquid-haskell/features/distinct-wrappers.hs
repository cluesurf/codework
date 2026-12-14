module DistinctWrappers (Celsius (..), Fahrenheit (..), isBoiling) where

newtype Celsius = Celsius Double
  deriving (Eq, Show)

newtype Fahrenheit = Fahrenheit Double
  deriving (Eq, Show)

isBoiling :: Celsius -> Bool
isBoiling (Celsius temp) = temp >= 100.0

-- Compile-time type errors:
-- badRaw        = isBoiling 100.0
-- badFahrenheit = isBoiling (Fahrenheit 100.0)

main :: IO ()
main = print (isBoiling (Celsius 100.0))
