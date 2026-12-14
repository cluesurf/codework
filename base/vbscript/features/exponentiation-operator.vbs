Dim leftAssoc, rightGrouped, negPower
leftAssoc = 2 ^ 3 ^ 2     ' VBScript ^ is left-associative: (2 ^ 3) ^ 2 = 64
rightGrouped = 2 ^ (3 ^ 2) ' 512
negPower = -2 ^ 2         ' -(2 ^ 2) = -4
WScript.Echo leftAssoc & ", " & rightGrouped & ", " & negPower
