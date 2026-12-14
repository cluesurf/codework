-- Generate API HTML docs with Haddock:
--   cabal haddock all
module BuiltInDocumentationGenerator (addTax) where

-- | Adds a tax rate to a net price and returns the gross total.
{-@ addTax :: { p:Double | p >= 0.0 } -> { r:Double | r >= 0.0 } -> Double @-}
addTax
  :: Double -- ^ Base price before tax
  -> Double -- ^ Fractional tax rate such as 0.08
  -> Double -- ^ Price including tax
addTax price rate = price * (1.0 + rate)

main :: IO ()
main = print (addTax 100.0 0.08)
