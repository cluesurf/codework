module ConditionalConformance (Box (..), Opaque (..)) where

newtype Box a = Box a

data Opaque = Opaque

instance Eq a => Eq (Box a) where
  Box left == Box right = left == right

-- Opaque has no Eq instance, so Box Opaque does not satisfy Eq:
-- invalid = Box Opaque == Box Opaque -- No instance for (Eq Opaque)

main :: IO ()
main = do
  print (Box (5 :: Int) == Box 5)
  print (Box (5 :: Int) == Box 6)
