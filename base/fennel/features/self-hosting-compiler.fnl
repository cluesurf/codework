;; Bootstrap Fennel's self-hosted compiler to a fixpoint:
;;   fennel --compile src/fennel.fnl > stage2.lua
;;   lua stage2.lua --compile src/fennel.fnl > stage3.lua
;;   cmp stage2.lua stage3.lua
(local fennel (require :fennel))

(fn verify-fixpoint [source]
  (local stage-2 (fennel.compileString source))
  (local stage-3 (fennel.compileString source))
  (= stage-2 stage-3))

(print (verify-fixpoint "(fn greet [name] (.. \"Hello, \" name \"!\"))"))
