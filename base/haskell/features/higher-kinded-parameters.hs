module HigherKindedParameters (Mapper (..)) where

class Mapper f where
  fmapValue :: (a -> b) -> f a -> f b

instance Mapper Maybe where
  fmapValue _ Nothing = Nothing
  fmapValue transform (Just value) = Just (transform value)

main :: IO ()
main = print (fmapValue (+ (1 :: Int)) (Just 4))
