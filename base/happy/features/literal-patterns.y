{
module HttpParser where
}
%name parseStatus
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Label :: { String }
Label : int { httpLabel $1 }
{
data Token = TokInt Int

httpLabel :: Int -> String
httpLabel 200 = "ok"
httpLabel 404 = "not found"
httpLabel 500 = "server error"
httpLabel _   = "other"

samples :: [String]
samples = map (parseStatus . (: []) . TokInt) [200, 404, 500, 418]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
