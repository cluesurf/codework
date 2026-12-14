{-# LANGUAGE StaticPointers #-}
module MobileClosureSerialization (evalRemoteClosure) where

import GHC.StaticPtr (StaticKey, StaticPtr, deRefStaticPtr, staticKey)

multiply :: Int -> Int -> Int
multiply multiplier value = value * multiplier

data SerializedClosure = SerializedClosure StaticKey Int

evalRemoteClosure :: StaticPtr (Int -> Int -> Int) -> Int -> Int -> Int
evalRemoteClosure codePtr multiplier input =
  let _wireKey = staticKey codePtr
      fn = deRefStaticPtr codePtr
   in fn multiplier input

main :: IO ()
main = print (evalRemoteClosure (static multiply) 3 14)
