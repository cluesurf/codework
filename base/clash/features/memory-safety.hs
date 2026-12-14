{-# LANGUAGE DataKinds #-}
module MemorySafety where

import Clash.Prelude

-- Clash compiles Vec values to static wires and registers with zero GC.
sumAndUpdate :: Vec 4 (Unsigned 16) -> (Unsigned 16, Vec 4 (Unsigned 16))
sumAndUpdate vec =
  let total   = sum vec
      updated = replace (0 :: Index 4) total vec
  in (total, updated)

sample :: (Unsigned 16, Vec 4 (Unsigned 16))
sample = sumAndUpdate (10 :> 20 :> 30 :> 40 :> Nil)
