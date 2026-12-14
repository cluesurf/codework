module Main

import StdEnv

// Borrow array immutably via unique-observer (&) or strict read, then update uniquely
sumAndAppend :: *{!Int} -> (Int, *{!Int})
sumAndAppend arr
    # (total, arr1) = foldSum 0 0 arr
    # arr2          = {arr1 & [0] = total}
    = (total, arr2)
where
    foldSum :: !Int !Int *{!Int} -> (Int, *{!Int})
    foldSum i acc a
        | i >= size a = (acc, a)
        # (v, a1)     = a![i]
        = foldSum (i + 1) (acc + v) a1

Start :: Int
Start = fst (sumAndAppend {10, 20, 30})
