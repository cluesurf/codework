module ExactClosedRecordTypes (Point2D, sumPoint, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- A record type without a row tail (| r) is closed and rejects extra fields.
type Point2D = { x :: Int, y :: Int }

sumPoint :: Point2D -> Int
sumPoint p = p.x + p.y

-- sumPoint { x: 3, y: 4, z: 5 } fails to compile due to unexpected field z.
main :: Effect Unit
main = logShow (sumPoint { x: 3, y: 4 })
