{
module CityParser where
import Data.Maybe (fromMaybe)
}
%name parseCity
%tokentype { Token }
%error { happyError }
%token code { TokCode $$ }
%%
City :: { String }
City : code { fromMaybe "unknown" (findCity $1) }
{
data Token = TokCode String

findCity :: String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _     = Nothing

samples :: [String]
samples = [parseCity [TokCode "BKY"], parseCity [TokCode "ZZZ"]]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
