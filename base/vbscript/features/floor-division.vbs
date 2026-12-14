Dim floorPos, floorNeg, truncNeg
floorPos = Int(7 / 2)   ' 3 (floor toward -infinity)
floorNeg = Int(-7 / 2)  ' -4 (floor toward -infinity)
truncNeg = -7 \ 2       ' -3 (backslash truncates toward zero)
WScript.Echo floorPos & ", " & floorNeg & ", " & truncNeg
