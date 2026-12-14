-- Uses purescript-profunctor-lenses (`Data.Lens`, `Data.Lens.Record`).
module FirstClassOpticsAndLenses (Address, Company, companyAddressZip, main) where

import Prelude

import Data.Lens (Lens', set, view)
import Data.Lens.Record (prop)
import Effect (Effect)
import Effect.Console (log)
import Type.Proxy (Proxy(..))

type Address = { zipCode :: String }
type Company = { name :: String, address :: Address }

companyAddressZip :: Lens' Company String
companyAddressZip =
  prop (Proxy :: Proxy "address") <<< prop (Proxy :: Proxy "zipCode")

main :: Effect Unit
main = do
  let company = { name: "Analytical Inc", address: { zipCode: "94704" } }
  let updated = set companyAddressZip "94720" company
  log (view companyAddressZip company)
  log (view companyAddressZip updated)
