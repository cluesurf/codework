Option Explicit

' Assuming class Node has Public Value As Long
Public Sub DemoIdentity()
    Dim first As New Node, second As New Node, same As Node
    first.Value = 1: second.Value = 1
    Set same = first
    Debug.Print (first.Value = second.Value), (first Is second) ' True, False
    Debug.Print (first.Value = same.Value), (first Is same)     ' True, True
End Sub
