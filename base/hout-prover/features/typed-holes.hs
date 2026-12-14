applyTwice :: (Int -> Int) -> Int -> Int
applyTwice f x = f _hole

-- GHC reports: Found hole: _hole :: Int
-- Relevant bindings include f :: Int -> Int, x :: Int
