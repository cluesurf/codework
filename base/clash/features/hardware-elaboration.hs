{-# LANGUAGE DataKinds #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE TypeOperators #-}
module HardwareElaboration where

import Clash.Prelude

shiftRegister
  :: forall stages width dom.
     (HiddenClockResetEnable dom, KnownNat stages, KnownNat width)
  => Signal dom (BitVector width)
  -> Signal dom (BitVector width)
shiftRegister sig = last (iterate (SNat @(stages + 1)) (register 0) sig)

-- Elaborates at compile time into a flat 3-stage 8-bit register chain
topEntity
  :: Clock System
  -> Reset System
  -> Enable System
  -> Signal System (BitVector 8)
  -> Signal System (BitVector 8)
topEntity = exposeClockResetEnable (shiftRegister @3 @8)
