module ConstraintUnification (Endpoint (..), validPort, conflictPort) where

import Control.Search.AllValues (getAllValues)

data Endpoint = Endpoint { port :: Int }
  deriving (Eq, Show)

validSchema :: Endpoint -> Bool
validSchema (Endpoint p) = p >= 1024 && p <= 65535

unifyEndpoint :: Endpoint -> Endpoint -> Endpoint
unifyEndpoint left right | (left =:= right) & validSchema left = left

validPort :: IO [Endpoint]
validPort = getAllValues (let schema free in unifyEndpoint schema (Endpoint 8080))

conflictPort :: IO [Endpoint]
conflictPort = getAllValues (unifyEndpoint (Endpoint 8080) (Endpoint 9090))

main :: IO ()
main = do
  validPort >>= print
  conflictPort >>= print
