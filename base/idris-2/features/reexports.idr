module PreludeFacade

-- Re-export MathInternal publicly so callers importing PreludeFacade
-- receive `clamp` without importing MathInternal directly.
import public MathInternal

clampedHigh : Int
clampedHigh = clamp 15 0 10

clampedLow : Int
clampedLow = clamp (-2) 0 10
