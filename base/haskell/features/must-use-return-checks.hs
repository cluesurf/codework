{-# OPTIONS_GHC -Werror=unused-do-bind #-}
module MustUseReturnChecks (saveRecord, runChecked) where

saveRecord :: Int -> IO (Either String Bool)
saveRecord recordId
  | recordId > 0 = pure (Right True)
  | otherwise = pure (Left "invalid id")

runChecked :: IO ()
runChecked = do
  -- A bare call discarding Either fails under -Werror=unused-do-bind:
  -- saveRecord 1
  status <- saveRecord 1
  print status

main :: IO ()
main = runChecked
