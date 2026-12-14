module LexicalScope (base, addBase, callWithShadowedBase, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

base :: Int
base = 10

addBase :: Int -> Int
addBase x = x + base

callWithShadowedBase :: Int
callWithShadowedBase =
  let
    base = 100
  in
    addBase 5

main :: Effect Unit
main = logShow callWithShadowedBase
