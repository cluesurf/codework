module Main where

import Prelude

import Code (greet)
import Effect (Effect)
import Effect.Console (log)

main :: Effect Unit
main = log greet
