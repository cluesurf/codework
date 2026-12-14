module DeterministicDestruction (ScopeGuard (..), withScopeGuard, runNestedScopes) where

import Control.Exception (bracket)
import Data.IORef (IORef, modifyIORef', newIORef, readIORef)

newtype ScopeGuard = ScopeGuard { guardName :: String }

withScopeGuard :: String -> IORef [String] -> IO a -> IO a
withScopeGuard name logRef action =
  bracket
    (pure (ScopeGuard name))
    (\guard -> modifyIORef' logRef (++ ["drop:" ++ guardName guard]))
    (\_ -> action)

runNestedScopes :: IO [String]
runNestedScopes = do
  logRef <- newIORef []
  withScopeGuard "outer" logRef $
    withScopeGuard "inner" logRef $
      pure ()
  readIORef logRef
