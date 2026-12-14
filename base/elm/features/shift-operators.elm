module ShiftOperators exposing (arithmeticRight, leftShift, logicalRight)

import Bitwise


leftShift : Int
leftShift =
    3 |> Bitwise.shiftLeftBy 2


arithmeticRight : Int
arithmeticRight =
    (-16) |> Bitwise.shiftRightBy 2


logicalRight : Int
logicalRight =
    (-16) |> Bitwise.shiftRightZfBy 2
