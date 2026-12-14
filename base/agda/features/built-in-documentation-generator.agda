-- Generate hyperlinked HTML reference pages directly with Agda's built-in flag:
--   agda --html --html-dir=docs BuiltInDocumentationGenerator.agda
module BuiltInDocumentationGenerator where

open import Data.Float using (Float; _+_; _*_)

{-|
Computes the tax-inclusive total for `price` at fractional tax `rate`.
-}
addTax : Float → Float → Float
addTax price rate = price * (1.0 + rate)

totalWithTax : Float
totalWithTax = addTax 100.0 0.08
