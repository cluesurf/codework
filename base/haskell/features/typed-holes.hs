module TypedHoles (applyTwice) where

-- Replacing (f x) with _hole makes GHC report:
-- Found hole: _hole :: Int, with bindings f :: Int -> Int, x :: Int
applyTwice :: (Int -> Int) -> Int -> Int
applyTwice f x = f (f x)

main :: IO ()
main = print (applyTwice (+ 3) 4)
