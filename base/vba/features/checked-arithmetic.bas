Option Explicit

Public Function CheckedAddByte(ByVal a As Byte, ByVal b As Byte) As Variant
    On Error GoTo OverflowErr
    CheckedAddByte = CByte(a + b)
    Exit Function
OverflowErr:
    CheckedAddByte = "overflow"
End Function

Public Sub DemoChecked()
    Debug.Print CheckedAddByte(200, 50) ' 250
    Debug.Print CheckedAddByte(250, 10) ' overflow (Error 6)
End Sub
