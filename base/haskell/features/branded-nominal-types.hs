module BrandedNominalTypes (UserId (..), OrderId (..), fetchOrder) where

newtype UserId = UserId Int
  deriving (Eq, Show)

newtype OrderId = OrderId Int
  deriving (Eq, Show)

fetchOrder :: OrderId -> String
fetchOrder (OrderId identifier) = "order-" ++ show identifier

main :: IO ()
main = putStrLn (fetchOrder (OrderId 7))
