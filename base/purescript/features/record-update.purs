module RecordUpdate (Profile, original, promoted, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log, logShow)

type Profile = { name :: String, role :: String, active :: Boolean }

original :: Profile
original = { name: "Ada", role: "member", active: true }

promoted :: Profile
promoted = original { role = "admin" }

main :: Effect Unit
main = do
  logShow promoted
  log original.role
