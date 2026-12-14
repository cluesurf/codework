-- Companion TracingCollection.js delegates to the host JS tracing GC:
--   export const makeWeakRef = (value) => () => new WeakRef(value);
--   export const derefWeak = (ref) => () => ref.deref();
--   export const runGC = () => { if (globalThis.gc) globalThis.gc(); };
module TracingCollection (Node(..), main) where

import Prelude

import Data.Maybe (Maybe(..), isJust)
import Data.Nullable (Nullable, toMaybe)
import Effect (Effect)
import Effect.Console (log)
import Effect.Ref (Ref)
import Effect.Ref as Ref

newtype Node = Node { value :: String, next :: Maybe Node }
newtype CycleNode = CycleNode { name :: String, peer :: Ref (Maybe CycleNode) }

foreign import data WeakRef :: Type -> Type
foreign import makeWeakRef :: forall a. a -> Effect (WeakRef a)
foreign import derefWeak :: forall a. WeakRef a -> Effect (Nullable a)
foreign import runGC :: Effect Unit

main :: Effect Unit
main = do
  let chain = Node { value: "head", next: Just (Node { value: "middle", next: Just (Node { value: "tail", next: Nothing }) }) }
  weakOrphan <- do
    peerA <- Ref.new Nothing
    peerB <- Ref.new Nothing
    let orphanA = CycleNode { name: "orphanA", peer: peerA }
    let orphanB = CycleNode { name: "orphanB", peer: peerB }
    Ref.write (Just orphanB) peerA
    Ref.write (Just orphanA) peerB
    makeWeakRef orphanA
  runGC
  orphanAlive <- map (isJust <<< toMaybe) (derefWeak weakOrphan)
  case chain of
    Node { next: Just (Node { next: Just (Node { value }) }) } ->
      log (value <> ", orphanAlive=" <> show orphanAlive)
    _ -> pure unit
