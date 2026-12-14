module InfixApplication (divides) where

{-@ divides :: { a:Int | a /= 0 } -> Int -> Bool @-}
divides :: Int -> Int -> Bool
divides a b = b `mod` a == 0

main :: IO ()
main = do
  print (3 `divides` 12)
  print (5 `divides` 12)
