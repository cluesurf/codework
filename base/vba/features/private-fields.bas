' Class module: SecretCounter.cls
Option Explicit

Private mCount As Long

Private Sub Class_Initialize()
    mCount = 0
End Sub

Public Function NextValue() As Long
    mCount = mCount + 1
    NextValue = mCount
End Function

' External code cannot read or write instance.mCount directly
