{-# LANGUAGE TemplateHaskell #-}

module PhaseSeparation (addCompileOffset, offset, runtimeValue) where

import Language.Haskell.TH (Exp, Q)
import Language.Haskell.TH.Syntax (lift)

-- Phase 1 (compile-time): binds compile-time offset = 10 inside the macro builder.
addCompileOffset :: Int -> Q Exp
addCompileOffset x =
  let compileOffset = 10 :: Int
   in [| $(lift x) + $(lift compileOffset) |]

-- Phase 0 (runtime): independent runtime binding offset = 1.
offset :: Int
offset = 1

runtimeValue :: Int
runtimeValue = offset
