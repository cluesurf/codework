module HigherKindedParameters (Option (..), Functor (..)) where

import Prelude hiding (Functor, fmap)

data Option a = None | Some a
  deriving (Eq, Show)

class Functor f where
  fmap :: (a -> b) -> f a -> f b

instance Functor Option where
  fmap _ None     = None
  fmap fn (Some x) = Some (fn x)

main :: IO ()
main = print (fmap (\x -> x + 1) (Some (4 :: Int)))
