module HigherKindedParameters (Mappable (..)) where

class Mappable f where
  mapValue :: (a -> b) -> f a -> f b

instance Mappable Maybe where
  mapValue _ Nothing  = Nothing
  mapValue g (Just x) = Just (g x)

main :: IO ()
main = print (mapValue (+ (1 :: Int)) (Just 4))
