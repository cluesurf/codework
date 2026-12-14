{-# LANGUAGE QuasiQuotes #-}
module RawStrings (rawPath) where

import Text.RawString.QQ (r)

rawPath :: String
rawPath = [r|C:\users\ada\notes.txt|]

main :: IO ()
main = putStrLn rawPath
