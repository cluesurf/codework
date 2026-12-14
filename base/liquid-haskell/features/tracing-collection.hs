module TracingCollection (Node (..)) where

import Data.Maybe (isJust)
import System.Mem (performGC)
import System.Mem.Weak (deRefWeak, mkWeakPtr)

data Node = Node String (Maybe Node)

main :: IO ()
main = do
  let chain = Node "head" (Just (Node "middle" (Just (Node "tail" Nothing))))
  weakOrphan <- do
    let orphanA = Node "orphanA" (Just orphanB)
        orphanB = Node "orphanB" (Just orphanA)
    mkWeakPtr orphanA Nothing
  performGC
  reclaimed <- deRefWeak weakOrphan
  case chain of
    Node _ (Just (Node _ (Just (Node label Nothing)))) ->
      putStrLn (label ++ ", orphan alive=" ++ show (isJust reclaimed))
    _ -> pure ()
