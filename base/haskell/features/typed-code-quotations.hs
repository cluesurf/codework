{-# LANGUAGE TemplateHaskell #-}
module TypedCodeQuotations (quotedExpr, topOperator, evaluated) where

import Language.Haskell.TH (Exp (..), Q, nameBase, runQ)
import Language.Haskell.TH.Syntax (Code, examineCode, unType)

quotedExpr :: Code Q Int
quotedExpr = [|| 2 + 3 * 4 ||]

topOperator :: Exp -> String
topOperator (UInfixE _ (VarE op) _) = nameBase op
topOperator (InfixE _ (VarE op) _) = nameBase op
topOperator _ = "other"

evaluated :: Int
evaluated = $$([|| 2 + 3 * 4 ||])

main :: IO ()
main = do
  texp <- runQ (examineCode quotedExpr)
  putStrLn (topOperator (unType texp))
  print evaluated
