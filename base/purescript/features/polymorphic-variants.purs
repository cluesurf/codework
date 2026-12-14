-- Uses purescript-variant (`Data.Variant`) for open structural variants.
module PolymorphicVariants (Primary, Extended, codeFor, wideHandler, main) where

import Prelude

import Data.Variant (Variant, expand, inj, match)
import Effect (Effect)
import Effect.Console (log, logShow)
import Type.Proxy (Proxy(..))

type Primary = Variant ( red :: Unit, blue :: Unit )
type Extended = Variant ( red :: Unit, blue :: Unit, green :: Unit )

codeFor :: Primary -> Int
codeFor = match
  { red: \_ -> 1
  , blue: \_ -> 2
  }

wideHandler :: Extended -> String
wideHandler = match
  { red: \_ -> "warm"
  , blue: \_ -> "cool"
  , green: \_ -> "fresh"
  }

main :: Effect Unit
main = do
  let redColor = inj (Proxy :: Proxy "red") unit :: Primary
  let blueColor = inj (Proxy :: Proxy "blue") unit :: Primary
  logShow (codeFor redColor)
  log (wideHandler (expand blueColor))
