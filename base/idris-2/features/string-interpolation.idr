module StringInterpolation

import Data.String

Interpolation Int where
  interpolate = show

formatStatus : String -> Int -> String
formatStatus name unreadCount = "Hello, \{name} (\{unreadCount} unread)"

statusMessage : String
statusMessage = formatStatus "Ada" 3
