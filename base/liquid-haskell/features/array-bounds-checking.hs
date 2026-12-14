module ArrayBoundsChecking (readAt, readAtVerified) where

import Control.Exception (SomeException, catch, evaluate)
import Data.Array (Array, (!), listArray)

readAt :: Array Int Int -> Int -> Int
readAt nums idx = nums ! idx

{-@ readAtVerified :: xs:[Int] -> { i:Nat | i < len xs } -> Int / [len xs] @-}
readAtVerified :: [Int] -> Int -> Int
readAtVerified (x : _)  0 = x
readAtVerified (_ : xs) i = readAtVerified xs (i - 1)

main :: IO ()
main = do
  let nums = listArray (0, 2) [10, 20, 30]
  print (readAt nums 2)
  print (readAtVerified [10, 20, 30] 2)
  catch
    (evaluate (readAt nums 5) >>= print)
    (\err -> putStrLn ("bounds error: " ++ show (err :: SomeException)))
