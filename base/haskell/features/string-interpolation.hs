{-# LANGUAGE QuasiQuotes #-}
module StringInterpolation (formatStatus) where

import Data.String.Interpolate (i)

formatStatus :: String -> Int -> String
formatStatus name unreadCount = [i|Hello, #{name} (#{unreadCount} unread)|]

main :: IO ()
main = putStrLn (formatStatus "Ada" 3)
