-- Internal module MathInternal defines:
--   clamp :: Int -> Int -> Int -> Int
--   clamp x lo hi = max lo (min hi x)
-- Callers import PreludeFacade (clamp) without importing MathInternal.
module PreludeFacade (module MathInternal) where

import MathInternal (clamp) as MathInternal
