module DocumentationComments (double) where

import Clash.Prelude

-- | Compute twice the input integer.
--
-- Returns @2 * n@ for any input @n@.
double
  :: Int -- ^ Input integer @n@
  -> Int -- ^ Doubled result
double n = 2 * n

result :: Int
result = double 6
