{
module KeyValGrammar where
}
%name parseKeyVal
%tokentype { Token }
%error { happyError }
%token
  ident { TokIdent $$ }
  '='   { TokEq }
%%
Top   :: { (String, String) }
Top   : Pair            { $1 }

Pair  :: { (String, String) }
Pair  : Key '=' Value   { ($1, $3) }

Key   :: { String }
Key   : ident           { $1 }

Value :: { String }
Value : ident           { $1 }
{
data Token = TokIdent String | TokEq
sample :: (String, String)
sample = parseKeyVal [TokIdent "host", TokEq, TokIdent "localhost"]
happyError :: [Token] -> a
happyError _ = error "parse error"
}
