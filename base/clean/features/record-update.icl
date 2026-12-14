module Main

import StdEnv

:: Profile = { name :: String, role :: String, active :: Bool }

Start :: (String, String)
Start =
    let
        original = { name = "Ada", role = "member", active = True }
        promoted = { original & role = "admin" }
    in
        (original.role, promoted.role)
