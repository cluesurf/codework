{
module TupleParser where
}
%name parseEntry
%tokentype { Token }
%error { happyError }
%token text { TokText $$ } int { TokInt $$ }
%%
Entry :: { (String, Int) }
Entry : text int { ($1, $2) }
{
data Token = TokText String | TokInt Int

entry :: (String, Int)
entry = parseEntry [TokText "Ada", TokInt 1843]

name :: String
name = fst entry

year :: Int
year = snd entry

happyError :: [Token] -> a
happyError _ = error "parse error"
}
