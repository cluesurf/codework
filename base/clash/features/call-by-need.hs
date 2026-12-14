module CallByNeed where

import Clash.Prelude
import Data.IORef (modifyIORef', newIORef, readIORef)
import System.IO.Unsafe (unsafePerformIO)

addSelf :: Int -> Int
addSelf lazyValue = lazyValue + lazyValue

ignoreFirst :: Int -> Int -> Int
ignoreFirst _ fallback = fallback

demo :: IO (Int, Int, Int, Int)
demo = do
  computeCount <- newIORef (0 :: Int)
  let makeScore () = unsafePerformIO (modifyIORef' computeCount (+ 1) >> pure 21)
      ignored = ignoreFirst (makeScore ()) 99
  countAfterIgnore <- ignored `seq` readIORef computeCount
  let doubled = addSelf (makeScore ())
  countAfterAdd <- doubled `seq` readIORef computeCount
  pure (ignored, countAfterIgnore, doubled, countAfterAdd)
