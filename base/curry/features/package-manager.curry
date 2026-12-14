-- package.json (Curry Package Manager - cypm):
--   {
--     "name": "hello-demo",
--     "version": "0.1.0",
--     "author": "Ada Lovelace",
--     "synopsis": "Minimal Curry package demo",
--     "dependencies": { "base": ">= 3.0.0" }
--   }
-- Install dependencies and run with cypm:
--   cypm install && cypm exec pakcs :l HelloDemo :eval main :q
module HelloDemo (main) where

main :: IO ()
main = putStrLn "hello-demo ready"
