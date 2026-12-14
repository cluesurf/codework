{
module MacroGrammar where
}
%name parseUnless
%tokentype { Token }
%error { happyError }
%token
  'unless' { TokUnless }
  bool     { TokBool $$ }
  int      { TokInt $$ }
%%
Stmt :: { Int }
Stmt : unless(bool, int) { $1 }

-- Parameterized production macro expanded at parser-generation time.
unless(cond, body)
  : 'unless' cond body { if not $2 then $3 else 0 }
{
data Token = TokUnless | TokBool Bool | TokInt Int

firstResult :: Int
firstResult = parseUnless [TokUnless, TokBool False, TokInt 99]

secondResult :: Int
secondResult = parseUnless [TokUnless, TokBool True, TokInt 0]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
