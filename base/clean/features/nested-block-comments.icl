module Main

import StdEnv

activeValue :: Int
activeValue =
    /* Outer disabled branch
       /* Inner disabled expression: 100 + 200 */
       still inside outer comment */
    42

Start :: Int
Start = activeValue
