Option Explicit

Private baseValue As Long

Public Function AddBase(ByVal x As Long) As Long
    AddBase = x + baseValue
End Function

Public Function Caller() As Long
    Dim baseValue As Long
    baseValue = 100
    Caller = AddBase(5) ' uses module baseValue = 10 -> 15
End Function

Public Sub RunLexicalDemo()
    baseValue = 10
    Debug.Print Caller()
End Sub
