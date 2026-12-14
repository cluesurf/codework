{-# LANGUAGE DataKinds #-}
module Greet where

import Clash.Prelude
import qualified Prelude as P

greet :: String -> String
greet name = "Hello, " P.++ name P.++ "!"

-- Synthesizable entry compiled to readable Verilog via `clash --verilog Greet.hs`
topEntity :: Vec 11 (Unsigned 8)
topEntity =
  72 :> 101 :> 108 :> 108 :> 111 :> 44 :> 32 :> 65 :> 100 :> 97 :> 33 :> Nil

greeting :: String
greeting = greet "Ada"
