{-# LANGUAGE DataKinds #-}
module SaturatingArithmetic where

import Clash.Prelude

satPlus :: Unsigned 8
satPlus = satAdd SatBound 250 20 -- 255

satMinus :: Unsigned 8
satMinus = satSub SatBound 5 12 -- 0
