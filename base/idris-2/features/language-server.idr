-- idris2-lsp provides hover types, case splitting, and go-to-definition.
-- Hovering over `greet` reports: greet : String -> String
module LanguageServer

export
greet : String -> String
greet name = "Hello, " ++ name ++ "!"

main : IO ()
main = putStrLn (greet "Ada")
