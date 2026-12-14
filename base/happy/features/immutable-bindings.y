{
module PortParser where
}
%name parsePort
%tokentype { Token }
%error { happyError }
%token go { TokGo }
%%
Ports :: { (Int, Int) }
Ports : go { let port = 8080; nextPort = port + 1 in (port, nextPort) }
{
data Token = TokGo

-- Bindings in Happy actions are immutable; reassigning port = 9090 fails at compile time.
sample :: (Int, Int)
sample = parsePort [TokGo]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
