{
module Code (
  Token(..),
  BinaryOperator(..),
  Expression(..),
  parseProgram
) where
}

%name parseProgram Program
%tokentype { Token }
%error { parseError }
%monad { Either String } { (>>=) } { Right }

%token
  '('   { TokLParen }
  ')'   { TokRParen }
  let   { TokLet }
  call  { TokCall }
  neg   { TokNeg }
  '+'   { TokPlus }
  '-'   { TokMinus }
  '*'   { TokStar }
  '/'   { TokSlash }
  num   { TokNumber $$ }
  ident { TokIdent $$ }

%%

Program :: { Expression }
  : Expr { $1 }

Expr :: { Expression }
  : num                             { ExprNumber $1 }
  | ident                           { ExprIdent $1 }
  | '(' neg Expr ')'                { ExprNeg $3 }
  | '(' BinOp Expr Expr ')'         { ExprBinary $2 $3 $4 }
  | '(' let ident Expr Expr ')'     { ExprLet $3 $4 $5 }
  | '(' call ident ArgumentList ')' { ExprCall $3 (reverse $4) }

BinOp :: { BinaryOperator }
  : '+' { OpAdd }
  | '-' { OpSub }
  | '*' { OpMul }
  | '/' { OpDiv }

ArgumentList :: { [Expression] }
  : Expr              { [$1] }
  | ArgumentList Expr { $2 : $1 }

{
data Token
  = TokLParen
  | TokRParen
  | TokLet
  | TokCall
  | TokNeg
  | TokPlus
  | TokMinus
  | TokStar
  | TokSlash
  | TokNumber Double
  | TokIdent String
  deriving (Eq, Show)

data BinaryOperator
  = OpAdd
  | OpSub
  | OpMul
  | OpDiv
  deriving (Eq, Show)

data Expression
  = ExprNumber Double
  | ExprIdent String
  | ExprNeg Expression
  | ExprBinary BinaryOperator Expression Expression
  | ExprLet String Expression Expression
  | ExprCall String [Expression]
  deriving (Eq, Show)

parseError :: [Token] -> Either String a
parseError remaining = Left ("parse error near " ++ show (take 3 remaining))
}
