module ClockedSampling where

import Clash.Prelude

-- Sample `input` whenever `mask` is True and hold the last sampled value.
sampleHold
  :: HiddenClockResetEnable dom
  => Signal dom Bool
  -> Signal dom (Unsigned 8)
  -> Signal dom (Unsigned 8)
sampleHold mask input = out
  where
    held = register 0 out
    out  = mux mask input held

-- Mixing Signal values from distinct clock domains is rejected at compile time.
sampled :: [Unsigned 8]
sampled =
  sampleN 4 $
    withClockResetEnable systemClockGen systemResetGen enableGen $
      sampleHold (fromList [True, False, True, False]) (fromList [10, 20, 30, 40])
