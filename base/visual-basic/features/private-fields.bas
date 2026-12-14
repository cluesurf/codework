Option Explicit

' Class module: SecretCounter.cls
Private mCount As Long

Public Function NextValue() As Long
    mCount = mCount + 1
    NextValue = mCount
End Function

' Caller:
' Dim C As New SecretCounter
' Debug.Print C.NextValue(), C.NextValue() ' 1  2
' C.mCount = 99 ' Compile error: Method or data member not found
