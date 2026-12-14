module HigherKindedParameters where

import Clash.Prelude

class Mappable f where
  mapWith :: (a -> b) -> f a -> f b

instance Mappable Maybe where
  mapWith _ Nothing  = Nothing
  mapWith g (Just x) = Just (g x)

doubled :: Maybe Int
doubled = mapWith (* 2) (Just 21)
