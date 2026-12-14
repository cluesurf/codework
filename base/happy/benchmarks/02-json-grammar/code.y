{
module Code (
  Token(..),
  JsonValue(..),
  parseDocument
) where
}

%name parseDocument Document
%tokentype { Token }
%error { parseError }
%monad { Either String } { (>>=) } { Right }

%token
  '{'   { TokLBrace }
  '}'   { TokRBrace }
  '['   { TokLBracket }
  ']'   { TokRBracket }
  ':'   { TokColon }
  ','   { TokComma }
  str   { TokString $$ }
  num   { TokNumber $$ }
  true  { TokTrue }
  false { TokFalse }
  null  { TokNull }

%%

Document :: { JsonValue }
  : Value { $1 }

Value :: { JsonValue }
  : Object { $1 }
  | Array  { $1 }
  | str    { JsonString $1 }
  | num    { JsonNumber $1 }
  | true   { JsonBool True }
  | false  { JsonBool False }
  | null   { JsonNull }

Object :: { JsonValue }
  : '{' '}'            { JsonObject [] }
  | '{' MemberList '}' { JsonObject (reverse $2) }

MemberList :: { [(String, JsonValue)] }
  : Member                { [$1] }
  | MemberList ',' Member { $3 : $1 }

Member :: { (String, JsonValue) }
  : str ':' Value { ($1, $3) }

Array :: { JsonValue }
  : '[' ']'             { JsonArray [] }
  | '[' ElementList ']' { JsonArray (reverse $2) }

ElementList :: { [JsonValue] }
  : Value                 { [$1] }
  | ElementList ',' Value { $3 : $1 }

{
data Token
  = TokLBrace
  | TokRBrace
  | TokLBracket
  | TokRBracket
  | TokColon
  | TokComma
  | TokString String
  | TokNumber Double
  | TokTrue
  | TokFalse
  | TokNull
  deriving (Eq, Show)

data JsonValue
  = JsonObject [(String, JsonValue)]
  | JsonArray [JsonValue]
  | JsonString String
  | JsonNumber Double
  | JsonBool Bool
  | JsonNull
  deriving (Eq, Show)

parseError :: [Token] -> Either String a
parseError remaining = Left ("parse error near " ++ show (take 3 remaining))
}
