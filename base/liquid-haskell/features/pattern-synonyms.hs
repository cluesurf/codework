{-# LANGUAGE PatternSynonyms #-}

module PatternSynonyms (Point (..), pattern Origin, isOrigin) where

data Point = Point Int Int
  deriving (Eq, Show)

pattern Origin :: Point
pattern Origin = Point 0 0

isOrigin :: Point -> Bool
isOrigin Origin = True
isOrigin _      = False

main :: IO ()
main = do
  print (isOrigin (Point 0 0))
  print (isOrigin (Point 1 0))
  print (isOrigin Origin)
