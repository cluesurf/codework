module OrphanRules (LocalInt(..), main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

newtype LocalInt = LocalInt Int

-- Implementing external Show for a locally defined type compiles cleanly.
instance Show LocalInt where
  show (LocalInt n) = "LocalInt(" <> show n <> ")"

-- Implementing external Show for external Array Int fails with OrphanInstance.
main :: Effect Unit
main = log (show (LocalInt 7))
