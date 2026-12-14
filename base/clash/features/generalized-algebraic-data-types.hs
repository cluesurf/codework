{-# LANGUAGE GADTs #-}
module GeneralizedAlgebraicDataTypes where

import Clash.Prelude

data Expr a where
  IntLit  :: Int -> Expr Int
  BoolLit :: Bool -> Expr Bool
  Add     :: Expr Int -> Expr Int -> Expr Int

eval :: Expr a -> a
eval (IntLit n)  = n
eval (BoolLit b) = b
eval (Add x y)   = eval x + eval y

sumVal :: Int
sumVal = eval (Add (IntLit 19) (IntLit 23))

flagVal :: Bool
flagVal = eval (BoolLit True)
