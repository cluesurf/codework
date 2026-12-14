module ObjectFinalizers (ResourceHandle (..), createHandle) where

import Data.IORef (IORef, modifyIORef', newIORef, readIORef, writeIORef)
import System.Mem (performGC)
import System.Mem.Weak (addFinalizer)

newtype ResourceHandle = ResourceHandle Int

createHandle :: IORef [String] -> IO (IORef (Maybe ResourceHandle))
createHandle cleanupLog = do
  let handle = ResourceHandle 1
  addFinalizer handle (modifyIORef' cleanupLog (++ ["released"]))
  newIORef (Just handle)

main :: IO ()
main = do
  cleanupLog <- newIORef []
  holder <- createHandle cleanupLog
  writeIORef holder Nothing
  performGC
  readIORef cleanupLog >>= print
