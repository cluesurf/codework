import Data.IORef (modifyIORef', newIORef, readIORef)

base :: Int
base = 10

next :: Int
next = base + 5

main :: IO ()
main = do
  counter <- newIORef (0 :: Int)
  modifyIORef' counter (+ 2)
  count <- readIORef counter
  print (base, next, count)
