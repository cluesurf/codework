module Main

import StdEnv

// Types of nums, doubled, and total are inferred automatically
Start =
    let
        nums    = [1, 2, 3]
        doubled = map (\x -> x * 2) nums
        total   = sum doubled
    in
        total
