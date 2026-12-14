module NominalCompatibility (Account (..), Customer (..), closeAccount) where

newtype Account = Account { accountId :: Int }
  deriving (Eq, Show)

newtype Customer = Customer { customerId :: Int }
  deriving (Eq, Show)

closeAccount :: Account -> String
closeAccount (Account n) = "closed-" ++ show n

-- Rejected statically despite matching field representation:
-- badCall = closeAccount (Customer 1)

main :: IO ()
main = putStrLn (closeAccount (Account 1))
