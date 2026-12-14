;; Transpile Fennel to readable Lua source and run on any Lua runtime:
;;   fennel --compile source-to-source-transpilation.fnl > greet.lua
;;   lua greet.lua
(fn greet [name]
  (.. "Hello, " name "!"))

(print (greet "Ada"))
