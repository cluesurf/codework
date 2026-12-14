module TypeInference where

import Clash.Prelude
import qualified Prelude as P

doubledSum :: Int
doubledSum =
  let numbers = [1, 2, 3]
      doubled = P.map (* 2) numbers
  in P.sum doubled
