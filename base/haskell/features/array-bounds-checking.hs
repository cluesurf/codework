{-# LANGUAGE ScopedTypeVariables #-}
module ArrayBoundsChecking (readAt) where

import Control.Exception (SomeException, catch, evaluate)
import Data.Array (Array, listArray, (!))

readAt :: Array Int Int -> Int -> Int
readAt nums index = nums ! index

main :: IO ()
main = do
  let nums = listArray (0, 2) [10, 20, 30]
  print (readAt nums 2)
  catch
    (evaluate (readAt nums 5) >>= print)
    (\(err :: SomeException) -> putStrLn ("bounds error: " ++ show err))
