module SynchronousInstants where

import Clash.Prelude

-- Branch A emits `ready` and Branch B reacts with `done` in the same clock tick.
reactiveStep
  :: Signal dom Bool
  -> (Signal dom Bool, Signal dom Bool)
reactiveStep trigger = (ready, done)
  where
    ready = trigger
    done  = ready

-- Tick 0 evaluates to (True, True) instantaneously within the same cycle.
ticks :: [(Bool, Bool)]
ticks = sampleN 2 (bundle (reactiveStep (fromList [True, False])))
