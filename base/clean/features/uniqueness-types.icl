module Main

import StdEnv

// '*' guarantees a unique reference so array update mutates in place purely
updateSlot :: *{!Int} Int Int -> *{!Int}
updateSlot arr index value = {arr & [index] = value}

// Reusing arr0 after passing it to updateSlot is rejected by the uniqueness checker
Start :: [Int]
Start
    # arr0 = {10, 20, 30}
    # arr1 = updateSlot arr0 1 99
    = [x \\ x <-: arr1]
