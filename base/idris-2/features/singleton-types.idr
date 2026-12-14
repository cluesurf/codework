module SingletonTypes

import Data.Singleton

readyTag : String
readyTag = "ready"

acceptOnlyReady : Singleton readyTag -> Bool
acceptOnlyReady (Val _) = True

accepted : Bool
accepted = acceptOnlyReady (Val readyTag)

-- acceptOnlyReady (Val "pending") is rejected statically by the type checker.
