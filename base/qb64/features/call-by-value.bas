Option _Explicit

Dim price As Long, updated As Long
price = 50
' Extra parentheses evaluate an expression copy (call by value)
updated = AddTenLocally&((price))
Print updated; price
End

Function AddTenLocally& (amount As Long)
    amount = amount + 10
    AddTenLocally& = amount
End Function
