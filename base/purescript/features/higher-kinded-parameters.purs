module HigherKindedParameters (class Mappable, fmap, main) where

import Prelude

import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (logShow)

class Mappable f where
  fmap :: forall a b. (a -> b) -> f a -> f b

instance Mappable Maybe where
  fmap _ Nothing = Nothing
  fmap fn (Just value) = Just (fn value)

main :: Effect Unit
main = logShow (fmap (_ + 1) (Just 4))
