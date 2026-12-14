{-# LANGUAGE DataKinds #-}
module SharedGreet where

import Clash.Prelude
import qualified Prelude as P

-- One shared source compiled to VHDL (`clash --vhdl`),
-- Verilog (`clash --verilog`), SystemVerilog (`clash --systemverilog`),
-- and native host code (`ghc`).
greet :: String -> String
greet name = "Hello, " P.++ name P.++ "!"

topEntity :: Unsigned 8 -> Unsigned 8
topEntity byte = byte

message :: String
message = greet "Ada"
