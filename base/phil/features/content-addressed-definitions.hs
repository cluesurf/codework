module ContentAddressedDefinitions
  ( Term (..), contentHash, doubleTerm, quadBefore, quadAfter, sameIdentity, quad
  ) where

data Term = Var Int | Lit Int | Mul Term Term | App Term Term
  deriving (Eq, Show)

contentHash :: Term -> Int
contentHash (Var idx) = 17 + idx * 31
contentHash (Lit n) = 29 + n * 37
contentHash (Mul a b) = 41 + contentHash a * 53 + contentHash b * 59
contentHash (App f x) = 61 + contentHash f * 67 + contentHash x * 71

doubleTerm :: Term
doubleTerm = Mul (Var 0) (Lit 2)

quadBefore :: Term
quadBefore = App doubleTerm (App doubleTerm (Var 0))

quadAfter :: Term
quadAfter = let timesTwo = doubleTerm in App timesTwo (App timesTwo (Var 0))

sameIdentity :: Bool
sameIdentity = contentHash quadBefore == contentHash quadAfter

quad :: Int -> Int
quad x = timesTwo (timesTwo x) where timesTwo n = n * 2
