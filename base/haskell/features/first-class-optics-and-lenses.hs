{-# LANGUAGE RankNTypes #-}
module FirstClassOpticsAndLenses (Address (..), Company (..), companyAddressZip) where

import Data.Functor.Const (Const (..))
import Data.Functor.Identity (Identity (..))

type Lens s a = forall f. Functor f => (a -> f a) -> s -> f s

data Address = Address { zipCode :: String } deriving (Show)
data Company = Company { address :: Address } deriving (Show)

addressLens :: Lens Company Address
addressLens fn company = fmap (\a -> company { address = a }) (fn (address company))

zipCodeLens :: Lens Address String
zipCodeLens fn addr = fmap (\z -> addr { zipCode = z }) (fn (zipCode addr))

companyAddressZip :: Lens Company String
companyAddressZip = addressLens . zipCodeLens

main :: IO ()
main = do
  let company = Company (Address "94704")
      moved = runIdentity (companyAddressZip (const (Identity "94720")) company)
  putStrLn (getConst (companyAddressZip Const company) ++ " -> " ++ zipCode (address moved))
