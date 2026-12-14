module Main

import StdEnv

// Compile to native binary with: clm Main -o hello
Start :: *World -> *World
Start world0
    # (console, world1) = stdio world0
    # console           = fwrites "Hello, Ada!\n" console
    # (_, world2)       = fclose console world1
    = world2
