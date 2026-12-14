module LetPolymorphism (pairIdentity, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

pairIdentity :: Tuple Int String
pairIdentity =
  let
    id x = x
  in
    Tuple (id 42) (id "ok")

main :: Effect Unit
main = logShow pairIdentity
