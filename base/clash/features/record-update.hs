module RecordUpdate where

import Clash.Prelude

data Profile = Profile
  { name   :: String
  , role   :: String
  , active :: Bool
  }

original :: Profile
original = Profile { name = "Ada", role = "member", active = True }

promoted :: Profile
promoted = original { role = "admin" }

roles :: (String, String)
roles = (role original, role promoted)
