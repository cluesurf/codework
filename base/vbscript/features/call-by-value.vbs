Function AddTenLocally(ByVal amount)
    amount = amount + 10
    AddTenLocally = amount
End Function

Dim price, updated
price = 50
updated = AddTenLocally(price)
WScript.Echo updated & ", " & price ' 60, 50
