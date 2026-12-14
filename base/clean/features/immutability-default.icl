module Main

import StdEnv

// Bindings are immutable by default; in-place updates require uniqueness (*)
bumpCounter :: *{!Int} -> *{!Int}
bumpCounter counter = {counter & [0] = counter.[0] + 1}

Start :: (Int, Int)
Start
    # base    = 10
    # next    = base + 5
    # counter = bumpCounter (bumpCounter {0})
    = (next, counter.[0])
