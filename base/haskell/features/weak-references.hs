module WeakReferences (Node (..), makeWeakNode) where

import Data.IORef (IORef, newIORef, writeIORef)
import System.Mem (performGC)
import System.Mem.Weak (Weak, deRefWeak, mkWeakPtr)

newtype Node = Node String
  deriving (Eq, Show)

makeWeakNode :: String -> IO (IORef (Maybe Node), Weak Node)
makeWeakNode label = do
  let node = Node label
  holder <- newIORef (Just node)
  weakNode <- mkWeakPtr node Nothing
  pure (holder, weakNode)

main :: IO ()
main = do
  (holder, weakNode) <- makeWeakNode "cache"
  deRefWeak weakNode >>= print
  writeIORef holder Nothing
  performGC
  deRefWeak weakNode >>= print
