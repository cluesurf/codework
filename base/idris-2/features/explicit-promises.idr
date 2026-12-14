module ExplicitPromises

import Data.IORef

record Promise a where
  constructor MkPromise
  thunk : Lazy (IO a)
  cache : IORef (Maybe a)

forcePromise : Promise a -> IO a
forcePromise promise =
  case !(readIORef promise.cache) of
    Just cached => pure cached
    Nothing => do
      value <- force promise.thunk
      writeIORef promise.cache (Just value)
      pure value

runDemo : IO (Int, Int, Int, Int)
runDemo = do
  runCount <- newIORef (the Int 0)
  cache <- newIORef (the (Maybe Int) Nothing)
  let compute : IO Int
      compute = do
        modifyIORef runCount (+ 1)
        pure (7 * 6)
  let deferredTotal = MkPromise (delay compute) cache
  beforeCount <- readIORef runCount
  firstVal <- forcePromise deferredTotal
  secondVal <- forcePromise deferredTotal
  afterCount <- readIORef runCount
  pure (beforeCount, firstVal, secondVal, afterCount)
