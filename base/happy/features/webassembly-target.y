{
module AddWasm where
}
%name parseAdd
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Sum :: { Int }
Sum : int int { add $1 $2 }
{
data Token = TokInt Int

-- Compiled to .wasm via `happy AddWasm.y && wasm32-wasi-ghc AddWasm.hs`.
foreign export ccall add :: Int -> Int -> Int
add :: Int -> Int -> Int
add a b = a + b

happyError :: [Token] -> a
happyError _ = error "parse error"
}
