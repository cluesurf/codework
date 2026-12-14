module InlineValueClasses (UserId (..), isAdmin) where

newtype UserId = UserId { raw :: Int }
  deriving (Eq, Show)

isAdmin :: UserId -> Bool
isAdmin userId = raw userId == 1

-- Bare integers cannot be passed where UserId is expected:
-- invalid = isAdmin 1

main :: IO ()
main = print (isAdmin (UserId 1))
