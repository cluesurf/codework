module DataClassesAndDerivedRecords (Point (..)) where

data Point = Point
  { x :: Int,
    y :: Int
  }
  deriving (Eq, Ord, Show)

main :: IO ()
main = do
  let point = Point 3 4
      moved = point { y = 9 }
  print (point == Point 3 4)
  print moved
