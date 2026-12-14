{-# LANGUAGE OrPatterns #-}
module OrPatterns (isWeekend) where

isWeekend :: String -> Bool
isWeekend ("Sat"; "Sun") = True
isWeekend _ = False

main :: IO ()
main = do
  print (isWeekend "Sat")
  print (isWeekend "Sun")
  print (isWeekend "Mon")
