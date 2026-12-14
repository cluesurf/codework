{-# LANGUAGE TemplateHaskell #-}

module Quasiquotation (scaledExpr, scaleByThree) where

import Language.Haskell.TH (Exp, Q, pprint, runQ)
import Language.Haskell.TH.Syntax (lift)

scaledExpr :: Int -> Q Exp
scaledExpr scale = [| \x -> $(lift scale) * x |]

scaleByThree :: Int -> Int
scaleByThree = $(let scale = 3 :: Int in [| \x -> $(lift scale) * x |])

main :: IO ()
main = do
  ast <- runQ (scaledExpr 3)
  putStrLn (pprint ast)
  print (scaleByThree 5)
