{-# LANGUAGE DataKinds, GADTs, KindSignatures, LinearTypes #-}

module SessionTypes (Session (..), Endpoint, sendInt, recvString, closeEndpoint, runProtocol) where

import Data.Kind (Type)

data Session = Send Type Session | Recv Type Session | End

data Endpoint (s :: Session) where
  MkEndpoint :: String -> Endpoint s

sendInt :: Int -> Endpoint ('Send Int next) %1 -> Endpoint next
sendInt value (MkEndpoint _) = MkEndpoint ("ack-" ++ show value)

recvString :: Endpoint ('Recv String next) %1 -> (String, Endpoint next)
recvString (MkEndpoint reply) = (reply, MkEndpoint reply)

closeEndpoint :: Endpoint 'End %1 -> ()
closeEndpoint (MkEndpoint _) = ()

runProtocol :: Int -> Endpoint ('Send Int ('Recv String 'End)) %1 -> String
runProtocol value ch0 =
  case recvString (sendInt value ch0) of
    (reply, chEnd) ->
      case closeEndpoint chEnd of
        () -> reply
