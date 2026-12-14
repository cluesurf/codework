-- Generate browsable HTML / Pursuit API documentation with:
--   spago docs
module BuiltInDocumentationGenerator (addTax, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- | Computes a price after applying a fractional tax rate.
-- |
-- | Example: `addTax 100.0 0.08 == 108.0`
addTax :: Number -> Number -> Number
addTax price rate = price * (1.0 + rate)

main :: Effect Unit
main = logShow (addTax 100.0 0.08)
