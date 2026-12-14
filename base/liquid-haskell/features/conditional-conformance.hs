module ConditionalConformance (Box (..), Opaque (..)) where

newtype Box a = Box a
  deriving (Show)

instance Eq a => Eq (Box a) where
  Box left == Box right = left == right

data Opaque = Opaque

-- Fails at compile time because Opaque does not implement Eq:
-- badCompare = Box Opaque == Box Opaque

main :: IO ()
main = do
  print (Box (5 :: Int) == Box 5)
  print (Box (5 :: Int) == Box 6)
