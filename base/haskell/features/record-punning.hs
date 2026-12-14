{-# LANGUAGE NamedFieldPuns #-}
module RecordPunning (Endpoint (..), makeEndpoint, formatEndpoint) where

data Endpoint = Endpoint
  { host :: String,
    port :: Int
  }
  deriving (Eq, Show)

makeEndpoint :: Endpoint
makeEndpoint =
  let host = "api.local"
      port = 443
   in Endpoint { host, port }

formatEndpoint :: Endpoint -> String
formatEndpoint Endpoint { host, port } = host ++ ":" ++ show port

main :: IO ()
main = putStrLn (formatEndpoint makeEndpoint)
