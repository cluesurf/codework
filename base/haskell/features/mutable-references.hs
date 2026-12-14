module MutableReferences (addFive) where

import Data.IORef (IORef, modifyIORef', newIORef, readIORef)

addFive :: IORef Int -> IO ()
addFive ref = modifyIORef' ref (+ 5)

main :: IO ()
main = do
  total <- newIORef 10
  addFive total
  readIORef total >>= print
