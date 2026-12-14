module NominalCompatibility (Account (..), Customer (..), closeAccount) where

newtype Account = Account { accountId :: Int }
  deriving (Eq, Show)

newtype Customer = Customer { customerId :: Int }
  deriving (Eq, Show)

closeAccount :: Account -> String
closeAccount (Account identifier) = "closed-" ++ show identifier

-- Customer is rejected despite identical underlying Int representation:
-- invalid = closeAccount (Customer 1)

main :: IO ()
main = putStrLn (closeAccount (Account 1))
