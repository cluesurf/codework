module TypedHoles

applyTwice : (Int -> Int) -> Int -> Int
applyTwice f x = f ?hole

-- Checking this file reports:
--   f : Int -> Int
--   x : Int
--   hole : Int
-- Filling `?hole` with `(f x)` completes the definition.
