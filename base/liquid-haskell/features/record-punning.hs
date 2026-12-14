{-# LANGUAGE NamedFieldPuns #-}

module RecordPunning (Endpoint (..), unpackEndpoint, example) where

data Endpoint = Endpoint
  { host :: String
  , port :: Int
  } deriving (Eq, Show)

unpackEndpoint :: Endpoint -> (String, Int)
unpackEndpoint Endpoint { host, port } = (host, port)

example :: (String, Int)
example =
  let host = "api.local"
      port = 443
      endpoint = Endpoint { host, port }
   in unpackEndpoint endpoint

main :: IO ()
main = print example
