{
module LightParser where
}
%name parseNextLight
%tokentype { Token }
%error { happyError }
%token light { TokLight $$ }
%%
Next :: { TrafficLight }
Next : light { nextLight $1 }
{
data Token = TokLight TrafficLight
data TrafficLight = Red | Yellow | Green deriving (Eq, Show)

nextLight :: TrafficLight -> TrafficLight
nextLight Red    = Green
nextLight Green  = Yellow
nextLight Yellow = Red

happyError :: [Token] -> a
happyError _ = error "parse error"
}
