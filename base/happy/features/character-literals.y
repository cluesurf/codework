{
module CharParser where
import Data.Char (ord)
}
%name parseChars
%tokentype { Token }
%error { happyError }
%token ch { TokChar $$ }
%%
CodePoints :: { (Int, Int) }
CodePoints : ch ch { (ord $1, ord $2) }
{
data Token = TokChar Char

letter :: Char
letter = 'A'

omega :: Char
omega = 'Ω'

sample :: (Int, Int)
sample = parseChars [TokChar letter, TokChar omega]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
