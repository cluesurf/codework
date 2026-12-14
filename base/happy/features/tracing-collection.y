{
module TracingGcParser where
import System.Mem (performGC)
}
%name parseChain
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Chain :: { IO [Int] }
Chain : int int int { traceDemo $1 $2 $3 }
{
data Token = TokInt Int
data Node = Node Int (Maybe Node)

traceDemo :: Int -> Int -> Int -> IO [Int]
traceDemo a b c = do
  let headNode = Node a (Just (Node b (Just (Node c Nothing))))
      orphanA  = Node 91 (Just orphanB)
      orphanB  = Node 92 (Just orphanA)
  performGC
  let Node x (Just (Node y (Just (Node z _)))) = headNode
  pure [x, y, z]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
