-- Generate browsable HTML API documentation with Haddock:
--   cabal haddock
module BuiltInDocumentationGenerator (addTax) where

-- | Apply a fractional tax rate to a base price.
addTax
  :: Double -- ^ Base price before tax
  -> Double -- ^ Tax rate (for example 0.08 for 8 percent)
  -> Double -- ^ Total price including tax
addTax price rate = price * (1 + rate)

main :: IO ()
main = print (addTax 100.0 0.08)
