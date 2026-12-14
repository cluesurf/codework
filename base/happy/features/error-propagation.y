{
module PortCheckParser where
import Text.Read (readMaybe)
}
%name parseCheckedPort
%tokentype { Token }
%monad { Either String }
%error { happyError }
%token raw { TokRaw $$ }
%%
Port :: { Int }
Port : raw {% parsePort $1 >>= checkPrivileged }
{
data Token = TokRaw String

parsePort :: String -> Either String Int
parsePort raw = case readMaybe raw of
  Just p | p >= 1 && p <= 65535 -> Right p
  _                             -> Left ("invalid port: " ++ raw)

checkPrivileged :: Int -> Either String Int
checkPrivileged port
  | port < 1024 = Left "privileged port"
  | otherwise   = Right port

happyError :: [Token] -> Either String a
happyError _ = Left "parse error"
}
