module CallerLocationTracking (assertPositive) where

import GHC.Stack (HasCallStack, callStack, getCallStack, srcLocFile, srcLocStartLine)

assertPositive :: HasCallStack => Int -> Either String (String, Int)
assertPositive n
  | n <= 0 = Left "expected positive integer"
  | otherwise =
      case getCallStack callStack of
        ((_, loc) : _) -> Right (srcLocFile loc, srcLocStartLine loc)
        [] -> Left "missing call stack"

main :: IO ()
main = print (assertPositive 5)
