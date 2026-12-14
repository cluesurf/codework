Option Explicit

Public Sub Main()
    Dim Small As Byte
    Dim Port As Integer
    Dim Counter As Long
    Dim Scaled64 As Currency
    Small = 127
    Port = 32767
    Counter = 1000000000
    Scaled64 = 1000000000000@
    Debug.Print LenB(Small), LenB(Port), LenB(Counter), LenB(Scaled64) ' 1  2  4  8
End Sub
