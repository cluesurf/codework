{-# LANGUAGE TemplateHaskell #-}

module Splicing (flatList, emptyMiddle) where

import Language.Haskell.TH (Exp (ListE))
import Language.Haskell.TH.Syntax (Lift (lift))

flatList :: [Int]
flatList =
  $(do
      let middle = [2, 3, 4 :: Int]
      first <- lift (1 :: Int)
      midExprs <- mapM lift middle
      lastElem <- lift (5 :: Int)
      pure (ListE ([first] ++ midExprs ++ [lastElem])))

emptyMiddle :: [Int]
emptyMiddle =
  $(do
      let middle = [] :: [Int]
      first <- lift (1 :: Int)
      midExprs <- mapM lift middle
      lastElem <- lift (5 :: Int)
      pure (ListE ([first] ++ midExprs ++ [lastElem])))

main :: IO ()
main = print (flatList, emptyMiddle)
