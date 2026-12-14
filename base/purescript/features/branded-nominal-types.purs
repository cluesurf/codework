module BrandedNominalTypes (UserId(..), OrderId(..), fetchOrder, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

-- PureScript newtypes erase at runtime with zero wrapper overhead.
newtype UserId = UserId Int
newtype OrderId = OrderId Int

fetchOrder :: OrderId -> String
fetchOrder (OrderId id) = "order-" <> show id

-- Passing UserId 7 to fetchOrder is a compile-time type error.
main :: Effect Unit
main = log (fetchOrder (OrderId 7))
