{-# LANGUAGE DataKinds, KindSignatures #-}
module ChoreographicProgramming (Located (..), runChoreography) where

import GHC.TypeLits (Symbol)

newtype Located (party :: Symbol) a = Located { unLocate :: a }

send :: Located from a -> Located to a
send (Located payload) = Located payload

locally :: (a -> b) -> Located party a -> Located party b
locally transform (Located value) = Located (transform value)

runChoreography :: Int -> Int
runChoreography amount =
  let clientOrder = Located amount :: Located "client" Int
      serverOrder = send clientOrder :: Located "server" Int
      confirmed = locally (+ 5) serverOrder
      clientReceipt = send confirmed :: Located "client" Int
   in unLocate clientReceipt

main :: IO ()
main = print (runChoreography 50)
