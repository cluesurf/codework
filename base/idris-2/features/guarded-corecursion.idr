module GuardedCorecursion

import Data.Stream

%default total

ones : Stream Int
ones = 1 :: ones

firstThree : List Int
firstThree = take 3 ones

-- An unguarded stream such as `bad = tail bad` fails the productivity checker.
