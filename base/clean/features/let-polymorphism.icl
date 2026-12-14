module Main

import StdEnv

Start :: (Int, String)
Start =
    let id x = x
    in (id 42, id "ok")
