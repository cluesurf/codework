-- Companion ZeroOverheadFfi.js (bound directly with zero wrapper closures):
--   export const cHypotImpl = Math.hypot;
module ZeroOverheadFfi (cHypot, main) where

import Prelude

import Data.Function.Uncurried (Fn2, runFn2)
import Effect (Effect)
import Effect.Console (logShow)

foreign import cHypotImpl :: Fn2 Number Number Number

-- runFn2 inlines directly to cHypotImpl(a, b) with zero marshaling overhead.
cHypot :: Number -> Number -> Number
cHypot a b = runFn2 cHypotImpl a b

main :: Effect Unit
main = do
  logShow (cHypot 3.0 4.0)
  logShow (cHypot 5.0 12.0)
