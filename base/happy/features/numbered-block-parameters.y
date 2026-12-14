{
module PositionalParser where
import Data.List (sortOn)
}
%name parseBatch
%tokentype { Token }
%error { happyError }
%token
  nums  { TokNums $$ }
  pairs { TokPairs $$ }
%%
Result :: { ([Int], [(String, Int)]) }
Result : nums pairs { (map (+ 5) $1, sortOn fst $2) }
{
data Token = TokNums [Int] | TokPairs [(String, Int)]

-- $1 and $2 bind positional RHS values without named parameter lists.
sample :: ([Int], [(String, Int)])
sample = parseBatch [TokNums [10, 20, 30], TokPairs [("b", 2), ("a", 1), ("c", 3)]]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
