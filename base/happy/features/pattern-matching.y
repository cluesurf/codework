{
module ScoreParser where
}
%name parseGrade
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Grade :: { String }
Grade : int { classifyScore $1 }
{
data Token = TokInt Int

classifyScore :: Int -> String
classifyScore 100 = "perfect"
classifyScore s
  | s >= 80   = "strong"
  | s >= 60   = "passing"
  | otherwise = "retry"

samples :: [String]
samples = map (parseGrade . (: []) . TokInt) [100, 88, 65, 42]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
