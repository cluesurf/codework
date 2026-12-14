{-# LANGUAGE NoImplicitPrelude #-}
module SelectiveImports where

import Clash.Prelude hiding (abs, max, min)
import Stats (max, min)

lowest :: Int
lowest = min 3 7

highest :: Int
highest = max 3 7

-- Calling `abs (-3)` here fails to compile: Variable not in scope: abs
