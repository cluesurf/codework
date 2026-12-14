Option Explicit

Public Function AddTenLocally(ByVal Amount As Long) As Long
    Amount = Amount + 10
    AddTenLocally = Amount
End Function

Public Sub Main()
    Dim Price As Long
    Dim Result As Long
    Price = 50
    Result = AddTenLocally(Price)
    Debug.Print Result, Price ' 60  50
End Sub
