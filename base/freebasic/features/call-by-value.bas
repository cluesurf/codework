Function addTenLocally(ByVal amount As Integer) As Integer
    amount = amount + 10
    Return amount
End Function

Dim As Integer price = 50
Dim As Integer updated = addTenLocally(price)
Print updated, price
