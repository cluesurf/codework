import System.Mem (performGC)

data Node = Node String Node | End

main :: IO ()
main = do
  let reachable = Node "head" (Node "middle" (Node "tail" End))
  let orphanA = Node "orphanA" orphanB
      orphanB = Node "orphanB" orphanA
  performGC
  case reachable of
    Node label _ -> putStrLn ("survived: " ++ label)
    End -> putStrLn "empty"
