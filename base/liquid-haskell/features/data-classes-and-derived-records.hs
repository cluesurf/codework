module DataClassesAndDerivedRecords (Point (..)) where

data Point = Point
  { x :: Int
  , y :: Int
  } deriving (Eq, Ord, Show)

main :: IO ()
main = do
  let origin = Point 3 4
      moved  = origin { y = 9 }
  print (origin == Point 3 4)
  print moved
