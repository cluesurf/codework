Option Explicit

Public Sub Main()
    Dim Count As Long
    On Error Resume Next
    Count = CLng("abc")
    If Err.Number <> 0 Then
        ' Classic VB runtime error 13 is documented as Type mismatch
        Debug.Print "Error " & Err.Number & ": " & Err.Description
        Err.Clear
    End If
End Sub
