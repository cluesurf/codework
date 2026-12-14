module FixedWidthIntegers

import Data.Bits

small : Int8
small = 127

port : Bits16
port = 65535

counter : Int64
counter = 1_000_000_000_000

byteSizes : (Nat, Nat, Nat)
byteSizes =
  ( div (bitSizeOf small) 8
  , div (bitSizeOf port) 8
  , div (bitSizeOf counter) 8
  )
