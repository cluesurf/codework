module Exceptions (NonPositiveError (..), parsePositive, safePositive) where

import Control.Exception (Exception, catch, throwIO)
import Text.Read (readMaybe)

newtype NonPositiveError = NonPositiveError String
  deriving (Show)

instance Exception NonPositiveError

parsePositive :: String -> IO Int
parsePositive text =
  case readMaybe text of
    Just n | n > 0 -> pure n
    _              -> throwIO (NonPositiveError ("non-positive input: " ++ text))

safePositive :: String -> IO Int
safePositive text =
  parsePositive text `catch` (\(NonPositiveError _) -> pure 0)

main :: IO ()
main = do
  safePositive "12" >>= print
  safePositive "-4" >>= print
