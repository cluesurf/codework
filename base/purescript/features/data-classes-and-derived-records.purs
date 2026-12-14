module DataClassesAndDerivedRecords (Point(..), withY, main) where

import Prelude

import Data.Generic.Rep (class Generic)
import Data.Show.Generic (genericShow)
import Effect (Effect)
import Effect.Console (log, logShow)

newtype Point = Point { x :: Int, y :: Int }

derive newtype instance Eq Point
derive newtype instance Ord Point
derive instance Generic Point _

instance Show Point where
  show = genericShow

withY :: Int -> Point -> Point
withY nextY (Point record) = Point (record { y = nextY })

main :: Effect Unit
main = do
  let origin = Point { x: 3, y: 4 }
  logShow (origin == Point { x: 3, y: 4 })
  log (show (withY 9 origin))
