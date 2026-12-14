module StructuralCompatibility (Product, printLabel, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

type Product = { label :: String, price :: Int }

printLabel :: forall r. { label :: String | r } -> String
printLabel item = "Label is " <> item.label

main :: Effect Unit
main = do
  let product :: Product
      product = { label: "Tea", price: 5 }
  log (printLabel product)
