module CallByNeed (addSelf, ignoreFirst) where

import Data.IORef (IORef, modifyIORef', newIORef, readIORef)
import System.IO.Unsafe (unsafePerformIO)

{-@ addSelf :: x:Int -> { v:Int | v == 2 * x } @-}
addSelf :: Int -> Int
addSelf lazyValue = lazyValue + lazyValue

ignoreFirst :: Int -> Int -> Int
ignoreFirst _ fallback = fallback

{-# NOINLINE computeScore #-}
computeScore :: IORef Int -> Int
computeScore counter = unsafePerformIO $ do
  modifyIORef' counter (+ 1)
  pure 21

main :: IO ()
main = do
  counter <- newIORef 0
  print (ignoreFirst (computeScore counter) 9)
  readIORef counter >>= print
  print (addSelf (computeScore counter))
  readIORef counter >>= print
