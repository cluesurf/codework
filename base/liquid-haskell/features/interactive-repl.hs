-- Launch GHCi with Liquid Haskell enabled via Cabal:
--   cabal repl
--   ghci> let x = 21
--   ghci> x * 2
--   42
module InteractiveRepl (x, result) where

{-@ x :: { v:Int | v == 21 } @-}
x :: Int
x = 21

{-@ result :: { v:Int | v == 42 } @-}
result :: Int
result = x * 2
