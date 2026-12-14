module TypeClasses where

import Clash.Prelude
import qualified Prelude as P

class Printable a where
  render :: a -> String

instance Printable Int where
  render = show

instance Printable Bool where
  render True  = "true"
  render False = "false"

formatPair :: (Printable a, Printable b) => (a, b) -> String
formatPair (a, b) = render a P.++ ", " P.++ render b

output :: String
output = formatPair (42 :: Int, True)
