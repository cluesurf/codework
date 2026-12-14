Option Explicit

Public Function FirstEven(ByVal Nums As Variant) As Long
    Dim Item As Variant
    For Each Item In Nums
        If CLng(Item) Mod 2 = 0 Then
            FirstEven = CLng(Item)
            Exit Function
        End If
    Next Item
    FirstEven = -1
End Function

Public Sub Main()
    Debug.Print FirstEven(Array(3, 7, 8, 10)) ' 8
End Sub
