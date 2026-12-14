{-# LANGUAGE NumericUnderscores #-}
module DigitSeparators where

import Clash.Prelude

oneMillion :: Unsigned 32
oneMillion = 1_000_000

matchesPlain :: Bool
matchesPlain = oneMillion == 1000000
