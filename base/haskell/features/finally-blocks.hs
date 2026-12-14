{-# LANGUAGE ScopedTypeVariables #-}
module FinallyBlocks (runWithCleanup) where

import Control.Exception (SomeException, catch, finally)
import Data.IORef (IORef, modifyIORef', newIORef, readIORef)

runWithCleanup :: Bool -> IORef [String] -> IO ()
runWithCleanup shouldFail logRef =
  finally
    (do
      modifyIORef' logRef (++ ["open"])
      if shouldFail then ioError (userError "boom") else pure ())
    (modifyIORef' logRef (++ ["closed"]))

main :: IO ()
main = do
  okLog <- newIORef []
  runWithCleanup False okLog
  readIORef okLog >>= print
  failLog <- newIORef []
  catch (runWithCleanup True failLog) (\(_ :: SomeException) -> pure ())
  readIORef failLog >>= print
