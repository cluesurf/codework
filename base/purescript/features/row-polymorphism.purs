module RowPolymorphism (addBadge, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)
import Prim.Row (class Lacks)
import Record as Record
import Type.Proxy (Proxy(..))

addBadge
  :: forall r
   . Lacks "badge" r
  => { name :: String | r }
  -> { name :: String, badge :: String | r }
addBadge record = Record.insert (Proxy :: Proxy "badge") "vip" record

main :: Effect Unit
main = do
  logShow (addBadge { name: "Ada", age: 36 })
  logShow (addBadge { name: "Lin" })
