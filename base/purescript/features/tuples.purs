-- Uses purescript-tuples (`Data.Tuple`).
module Tuples (pioneer, main) where

import Prelude

import Data.Tuple (Tuple(..), fst, snd)
import Effect (Effect)
import Effect.Console (log, logShow)

pioneer :: Tuple String Int
pioneer = Tuple "Ada" 1843

main :: Effect Unit
main = do
  log (fst pioneer)
  logShow (snd pioneer)
