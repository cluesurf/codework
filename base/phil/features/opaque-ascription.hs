module Meters
  ( Meters
  , ofInt
  , toInt
  , add
  ) where

-- Exporting Meters without its constructor seals the representation so
-- callers cannot mix Meters values with raw Int arithmetic.
newtype Meters = Meters Int
  deriving (Eq, Show)

ofInt :: Int -> Meters
ofInt = Meters

toInt :: Meters -> Int
toInt (Meters n) = n

add :: Meters -> Meters -> Meters
add (Meters a) (Meters b) = Meters (a + b)

sevenMeters :: Int
sevenMeters = toInt (add (ofInt 3) (ofInt 4))
