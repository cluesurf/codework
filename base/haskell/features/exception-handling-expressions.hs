{-# LANGUAGE ScopedTypeVariables #-}
module ExceptionHandlingExpressions (parseOrDefault) where

import Control.Exception (SomeException, catch, evaluate)

parseOrDefault :: String -> Int -> IO Int
parseOrDefault text fallback =
  catch
    (evaluate (read text))
    (\(_ :: SomeException) -> pure fallback)

main :: IO ()
main = do
  parseOrDefault "42" 0 >>= print
  parseOrDefault "bad" 0 >>= print
