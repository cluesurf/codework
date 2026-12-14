{-# LANGUAGE TemplateHaskell #-}
module HygienicMacros (swapPair) where

import Language.Haskell.TH (Exp, Q, mkName, pprint, runQ, varE)

-- Template Haskell gives the macro-local 'temp' a fresh unique name so caller
-- variables named 'temp' and 'other' never collide when spliced:
--   let temp = 1; other = 2 in $(swapPair [| temp |] [| other |]) == (2, 1)
swapPair :: Q Exp -> Q Exp -> Q Exp
swapPair first second =
  [| let temp = $(first) in ($(second), temp) |]

main :: IO ()
main = do
  expr <- runQ (swapPair (varE (mkName "temp")) (varE (mkName "other")))
  putStrLn (pprint expr)
