module Main

import StdEnv

readAt :: {!Int} Int -> Int
readAt nums index = nums.[index]

nums :: {!Int}
nums = {10, 20, 30}

// readAt nums 2 returns 30; readAt nums 5 traps with an index-out-of-range error
Start :: Int
Start = readAt nums 2
