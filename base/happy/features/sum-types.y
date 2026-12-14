{
module ShapeParser where
}
%name parseArea
%tokentype { Token }
%error { happyError }
%token
  circle { TokCircle }
  rect   { TokRect }
  num    { TokNum $$ }
%%
Area :: { Double }
Area : circle num     { area (Circle $2) }
     | rect num num   { area (Rectangle $2 $3) }
{
data Token = TokCircle | TokRect | TokNum Double
data Shape = Circle Double | Rectangle Double Double

area :: Shape -> Double
area (Circle r)      = pi * r * r
area (Rectangle w h) = w * h

happyError :: [Token] -> a
happyError _ = error "parse error"
}
