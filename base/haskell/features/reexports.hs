-- Facade module reexporting clamp from Math.Internal so callers never import internals.
module PreludeFacade (clamp, clampedSamples) where

import Math.Internal (clamp)

clampedSamples :: (Int, Int)
clampedSamples = (clamp 15 0 10, clamp (-2) 0 10)

main :: IO ()
main = print clampedSamples
