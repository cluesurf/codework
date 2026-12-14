{-# LANGUAGE DataKinds, GADTs, KindSignatures, LinearTypes #-}

module TypestateChecking (SocketState (..), Socket, openSocket, readSocket, closeSocket, sessionText) where

data SocketState = Open | Closed

data Socket (s :: SocketState) where
  OpenSocket :: String -> Socket 'Open
  ClosedSocket :: Socket 'Closed

openSocket :: Socket 'Open
openSocket = OpenSocket "data"

readSocket :: Socket 'Open %1 -> (String, Socket 'Open)
readSocket (OpenSocket payload) = (payload, OpenSocket payload)

closeSocket :: Socket 'Open %1 -> Socket 'Closed
closeSocket (OpenSocket _) = ClosedSocket

sessionText :: String
sessionText =
  case readSocket openSocket of
    (payload, stillOpen) ->
      case closeSocket stillOpen of
        ClosedSocket -> payload
-- Calling readSocket (closeSocket openSocket) is a compile-time typestate error.
