{-# LANGUAGE DataKinds #-}
module WrappingArithmetic where

import Clash.Prelude

wrapAdd :: Unsigned 8
wrapAdd = satAdd SatWrap 250 10 -- 4

wrapSub :: Unsigned 8
wrapSub = satSub SatWrap 2 5 -- 253
