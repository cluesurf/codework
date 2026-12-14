module FixedPointTypes where

import Clash.Prelude
import Data.Fixed (E2, Fixed)

-- Fixed E2 stores scaled integers with exact 0.01 resolution.
type Money = Fixed E2

sumMoney :: Money
sumMoney = (12.50 :: Money) + 3.75 -- 16.25

doubledMoney :: Money
doubledMoney = (10.00 :: Money) * 2 -- 20.00
