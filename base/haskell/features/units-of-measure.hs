{-# LANGUAGE DataKinds #-}
{-# LANGUAGE KindSignatures #-}
module UnitsOfMeasure (Unit (..), Quantity (..), addQuantity, divQuantity, speed) where

data Unit = Meter | Second | Per Unit Unit

newtype Quantity (u :: Unit) = Quantity { rawValue :: Double }
  deriving (Eq, Show)

addQuantity :: Quantity u -> Quantity u -> Quantity u
addQuantity (Quantity a) (Quantity b) = Quantity (a + b)

divQuantity :: Quantity a -> Quantity b -> Quantity ('Per a b)
divQuantity (Quantity a) (Quantity b) = Quantity (a / b)

speed :: Quantity ('Per 'Meter 'Second)
speed = divQuantity (Quantity 100.0 :: Quantity 'Meter) (Quantity 10.0 :: Quantity 'Second)

-- Adding Meter and Second is rejected at compile time:
-- invalid = addQuantity (Quantity 5.0 :: Quantity 'Meter) (Quantity 2.0 :: Quantity 'Second)

main :: IO ()
main = print speed
