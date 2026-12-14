{-# LANGUAGE ScopedTypeVariables #-}
module Exceptions (InvalidInput (..), parsePositive, safePositive) where

import Control.Exception (Exception, catch, throwIO)
import Text.Read (readMaybe)

newtype InvalidInput = InvalidInput String
  deriving (Show)

instance Exception InvalidInput

parsePositive :: String -> IO Int
parsePositive text =
  case readMaybe text of
    Just n | n > 0 -> pure n
    _ -> throwIO (InvalidInput ("expected positive integer: " ++ text))

safePositive :: String -> IO Int
safePositive text =
  catch (parsePositive text) (\(_ :: InvalidInput) -> pure 0)

main :: IO ()
main = do
  safePositive "12" >>= print
  safePositive "-4" >>= print
