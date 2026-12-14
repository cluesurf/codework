module TracingCollection (Node (..), tailLabel) where

data Node = Node String (Maybe Node)

-- Build an unreachable cyclic pair; Curry's tracing GC (GHC RTS in KiCS2 or
-- Prolog heap GC in PAKCS) reclaims the cycle once it has no live roots.
orphanCycle :: Node
orphanCycle =
  let orphanA = Node "orphanA" (Just orphanB)
      orphanB = Node "orphanB" (Just orphanA)
  in orphanA

tailLabel :: Node -> String
tailLabel (Node label Nothing)     = label
tailLabel (Node _     (Just next)) = tailLabel next

main :: IO ()
main = do
  let chain = Node "head" (Just (Node "middle" (Just (Node "tail" Nothing))))
  let _     = orphanCycle
  putStrLn (tailLabel chain)
