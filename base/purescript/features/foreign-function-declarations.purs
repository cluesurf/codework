-- Companion ForeignFunctionDeclarations.js (or C FFI with purescript-native):
--   export const cAbs = (value) => Math.abs(value) | 0;
module ForeignFunctionDeclarations (cAbs, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

foreign import cAbs :: Int -> Int

main :: Effect Unit
main = do
  logShow (cAbs (-42))
  logShow (cAbs 17)
