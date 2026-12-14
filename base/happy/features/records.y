{
module BookParser where
}
%name parseBook
%tokentype { Token }
%error { happyError }
%token text { TokText $$ } int { TokInt $$ }
%%
Summary :: { String }
Summary : text int { formatBook (Book { title = $1, pages = $2 }) }
{
data Token = TokText String | TokInt Int
data Book = Book { title :: String, pages :: Int }

formatBook :: Book -> String
formatBook book = title book ++ " (" ++ show (pages book) ++ " pages)"

sample :: String
sample = parseBook [TokText "SICP", TokInt 657]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
