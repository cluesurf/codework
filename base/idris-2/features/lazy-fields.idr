module LazyFields

import Data.IORef

record Report where
  constructor MkReport
  summaryThunk : Lazy (IO String)
  cachedSummary : IORef (Maybe String)

readSummary : Report -> IO String
readSummary report =
  case !(readIORef report.cachedSummary) of
    Just cached => pure cached
    Nothing => do
      text <- force report.summaryThunk
      writeIORef report.cachedSummary (Just text)
      pure text

runReportDemo : IO (Int, String, String, Int)
runReportDemo = do
  computeCount <- newIORef (the Int 0)
  cache <- newIORef (the (Maybe String) Nothing)
  let buildSummary : IO String
      buildSummary = do
        modifyIORef computeCount (+ 1)
        pure "total=42"
  let report = MkReport (delay buildSummary) cache
  beforeCount <- readIORef computeCount
  firstRead <- readSummary report
  secondRead <- readSummary report
  afterCount <- readIORef computeCount
  pure (beforeCount, firstRead, secondRead, afterCount)
