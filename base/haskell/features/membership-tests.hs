module MembershipTests (isAllowedRole) where

isAllowedRole :: String -> Bool
isAllowedRole role = role `elem` ["admin", "editor", "viewer"]

main :: IO ()
main = do
  print (isAllowedRole "editor")
  print (isAllowedRole "guest")
