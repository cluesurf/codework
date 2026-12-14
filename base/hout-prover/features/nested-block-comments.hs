activeValue :: Int
activeValue =
  {- Outer block comment disabling legacy paths:
     {- Inner block comment around an older expression:
        10 + 20
     -}
     still inside the outer block comment
  -}
  42

main :: IO ()
main = print activeValue
