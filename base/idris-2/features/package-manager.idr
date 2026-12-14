-- hello-demo.ipkg:
--   package hello-demo
--   main = Main
--   executable = hello-demo
--   depends = base
-- Build with the Idris 2 Pack package manager:
--   pack build hello-demo.ipkg
module Main

main : IO ()
main = putStrLn "hello-demo ready"
