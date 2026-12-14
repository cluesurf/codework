module DataflowVariables (runDataflowBind) where

import Control.Concurrent (forkIO)
import Control.Concurrent.MVar (newEmptyMVar, putMVar, readMVar)

runDataflowBind :: Int -> IO Int
runDataflowBind input = do
  result <- newEmptyMVar
  output <- newEmptyMVar
  _ <- forkIO $ do
    value <- readMVar result
    putMVar output (value + 1)
  putMVar result input
  readMVar output

main :: IO ()
main = runDataflowBind 41 >>= print
