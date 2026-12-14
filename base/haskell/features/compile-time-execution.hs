{-# LANGUAGE TemplateHaskell #-}
module CompileTimeExecution (fact6) where

import Language.Haskell.TH.Syntax (lift)

-- Evaluated during compilation and embedded directly as the literal 720.
fact6 :: Integer
fact6 = $(let factorial n = product [1 .. n] in lift (factorial (6 :: Integer)))

main :: IO ()
main = print fact6
