{
module ConstructorParser where
}
%name parseShape
%tokentype { Token }
%error { happyError }
%token
  circle { TokCircle $$ }
  rect   { TokRect $$ }
%%
Area :: { Double }
Area : circle { area (Circle $1) }
     | rect   { let (w, h) = $1 in area (Rect w h) }
{
data Token = TokCircle Double | TokRect (Double, Double)
data Shape = Circle Double | Rect Double Double

area :: Shape -> Double
area (Circle r) = pi * r * r
area (Rect w h) = w * h

happyError :: [Token] -> a
happyError _ = error "parse error"
}
