-- greet-cli.ipkg:
--   package greet-cli
--   main = Main
--   executable = greet-cli
--   sourcedir = "src"
-- Build with the native Idris 2 package driver:
--   idris2 --build greet-cli.ipkg
module Main

main : IO ()
main = putStrLn "Hello from greet-cli!"
