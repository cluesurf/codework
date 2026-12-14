|| Compiled by mira into combinator-graph bytecode (.x) run on the Miranda VM
hello :: [char] -> [char]
hello name = "Hello, " ++ name ++ "!"

main :: [sys_message]
main = [Stdout (hello "Ada" ++ "\n")]
