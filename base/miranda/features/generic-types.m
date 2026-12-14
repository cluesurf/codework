|| Polymorphic type variables use *, **, ... for generic functions
first_or_default :: [*] -> * -> *
first_or_default [] fallback    = fallback
first_or_default (x:xs) fallback = x

first_num :: num
first_num = first_or_default [10, 20] 0

first_str :: [char]
first_str = first_or_default [] "none"
