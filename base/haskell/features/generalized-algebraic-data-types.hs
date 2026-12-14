{-# LANGUAGE GADTs #-}
module GeneralizedAlgebraicDataTypes (Expr (..), eval) where

data Expr a where
  IntLit :: Int -> Expr Int
  BoolLit :: Bool -> Expr Bool
  Add :: Expr Int -> Expr Int -> Expr Int

eval :: Expr a -> a
eval (IntLit n) = n
eval (BoolLit b) = b
eval (Add left right) = eval left + eval right

main :: IO ()
main = do
  print (eval (Add (IntLit 2) (IntLit 5)))
  print (eval (BoolLit True))
