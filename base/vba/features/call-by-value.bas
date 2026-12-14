Option Explicit

Public Function AddTenLocally(ByVal amount As Long) As Long
    amount = amount + 10
    AddTenLocally = amount
End Function

Public Sub DemoByVal()
    Dim price As Long
    price = 50
    Debug.Print AddTenLocally(price), price ' 60, 50
End Sub
