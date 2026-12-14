module Main

import StdEnv

class Printable a where
    render :: a -> String

instance Printable Int where
    render n = toString n

instance Printable Bool where
    render b = if b "true" "false"

formatPair :: a b -> String | Printable a & Printable b
formatPair x y = "(" +++ render x +++ ", " +++ render y +++ ")"

Start :: String
Start = formatPair 42 True
