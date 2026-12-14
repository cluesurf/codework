module TracingCollection

import Data.IORef

record Link where
  constructor MkLink
  label : String
  next : IORef (Maybe Link)

allocateOrphanCycle : IO ()
allocateOrphanCycle = do
  refA <- newIORef (the (Maybe Link) Nothing)
  refB <- newIORef (the (Maybe Link) Nothing)
  let orphanA = MkLink "orphanA" refA
  let orphanB = MkLink "orphanB" refB
  writeIORef refA (Just orphanB)
  writeIORef refB (Just orphanA)

-- Once allocateOrphanCycle returns, the Chez/Racket tracing GC reclaims
-- the unreachable cycle while the live head -> middle -> tail chain persists.
verifyChain : IO (Maybe String)
verifyChain = do
  tailNext <- newIORef (the (Maybe Link) Nothing)
  midNext <- newIORef (Just (MkLink "tail" tailNext))
  headNext <- newIORef (Just (MkLink "middle" midNext))
  let headNode = MkLink "head" headNext
  allocateOrphanCycle
  Just middle <- readIORef headNode.next
    | Nothing => pure Nothing
  Just tailNode <- readIORef middle.next
    | Nothing => pure Nothing
  pure (Just tailNode.label)
