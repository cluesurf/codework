module SingleAssignmentVariables (answer, matchesFortyTwo) where

answer :: Int
answer = 42

-- A conflicting rebinding in the same scope is rejected at compile time:
-- answer = 99 -- Multiple declarations of 'answer'

matchesFortyTwo :: Bool
matchesFortyTwo =
  case answer of
    42 -> True
    _ -> False

main :: IO ()
main = print (answer, matchesFortyTwo)
