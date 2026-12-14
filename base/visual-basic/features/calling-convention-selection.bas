Option Explicit

' Classic VB Declare uses the Win32 StdCall calling convention
Private Declare Function InvokeCallback Lib "hostlib.dll" (ByVal CallbackPtr As Long, ByVal A As Long, ByVal B As Long) As Long

Public Function AddIntegers(ByVal LeftVal As Long, ByVal RightVal As Long) As Long
    AddIntegers = LeftVal + RightVal
End Function

Public Sub Main()
    ' AddressOf exports a StdCall function pointer to native consumers
    Debug.Print InvokeCallback(AddressOf AddIntegers, 19, 23) ' 42
End Sub
