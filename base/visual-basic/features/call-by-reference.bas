Option Explicit

Public Sub SwapValues(ByRef LeftVal As Long, ByRef RightVal As Long)
    Dim Temp As Long
    Temp = LeftVal
    LeftVal = RightVal
    RightVal = Temp
End Sub

Public Sub Main()
    Dim Alpha As Long, Beta As Long
    Alpha = 10
    Beta = 25
    SwapValues Alpha, Beta
    Debug.Print Alpha, Beta ' 25  10
End Sub
