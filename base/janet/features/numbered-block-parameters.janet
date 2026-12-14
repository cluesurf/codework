# Short-fn syntax `|(expr)` binds positional arguments via `$`, `$0`, and `$1`.
(def shifted (map |(+ $ 5) [10 20 30]))
(def product (reduce |(* $0 $1) 1 [2 3 4]))
(def ordered (sorted [["b" 2] ["a" 1] ["c" 3]] |(< ($0 0) ($1 0))))

(pp shifted) # @[15 25 35]
(print product) # 24
(pp ordered) # @[["a" 1] ["b" 2] ["c" 3]]
