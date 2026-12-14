{
module ResultPortParser where
import Text.Read (readMaybe)
}
%name parsePortResult
%tokentype { Token }
%error { happyError }
%token text { TokText $$ }
%%
Result :: { Either String Int }
Result : text { parsePort $1 }
{
data Token = TokText String

parsePort :: String -> Either String Int
parsePort text = case readMaybe text of
  Just port | port >= 1 && port <= 65535 -> Right port
  _                                      -> Left ("invalid port: " ++ text)

samples :: [Either String Int]
samples = map (parsePortResult . (: []) . TokText) ["8080", "0", "abc"]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
