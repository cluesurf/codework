module CallByNeed (addSelf, ignoreFirst) where

import Data.IORef (IORef, modifyIORef, newIORef, readIORef)
import System.IO.Unsafe (unsafePerformIO)

addSelf :: Int -> Int
addSelf lazyValue = lazyValue + lazyValue

ignoreFirst :: Int -> Int -> Int
ignoreFirst _ fallback = fallback

computeScore :: IORef Int -> Int
computeScore counter = unsafePerformIO $ do
  modifyIORef counter (+ 1)
  return 21

main :: IO ()
main = do
  counter <- newIORef (0 :: Int)
  print (ignoreFirst (computeScore counter) 9)
  readIORef counter >>= print
  print (addSelf (computeScore counter))
  readIORef counter >>= print
