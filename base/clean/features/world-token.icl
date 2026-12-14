module Main

import StdEnv

greetWorld :: *World -> *World
greetWorld world0
    # (console, world1) = stdio world0
    # console           = fwrites "hello\n" console
    # (_, world2)       = fclose console world1
    = world2

Start :: *World -> *World
Start world0 = greetWorld world0
