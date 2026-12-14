module LazyFields (Report (..), makeReport) where

import Data.IORef (IORef, modifyIORef', newIORef, readIORef)
import System.IO.Unsafe (unsafeInterleaveIO)

data Report = Report { summary :: String }

makeReport :: IORef Int -> IO Report
makeReport counter = do
  deferredSummary <- unsafeInterleaveIO $ do
    modifyIORef' counter (+ 1)
    pure "total=42"
  pure (Report { summary = deferredSummary })

main :: IO ()
main = do
  computeCount <- newIORef 0
  report <- makeReport computeCount
  before <- readIORef computeCount
  putStrLn (summary report ++ " / " ++ summary report)
  after <- readIORef computeCount
  print (before, after)
