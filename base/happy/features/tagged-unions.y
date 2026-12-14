{
module TaggedUnionParser where
}
%name parseShapeArea
%tokentype { Token }
%error { happyError }
%token
  circle { TokCircle }
  rect   { TokRect }
  num    { TokNum $$ }
%%
ShapeVal :: { Shape }
ShapeVal : circle num   { Circle $2 }
         | rect num num { Rect $2 $3 }
{
data Token = TokCircle | TokRect | TokNum Double
data Shape = Circle Double | Rect Double Double

area :: Shape -> Double
area shape = case shape of
  Circle radius    -> pi * radius * radius
  Rect width height -> width * height

happyError :: [Token] -> a
happyError _ = error "parse error"
}
