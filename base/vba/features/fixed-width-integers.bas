Option Explicit

Public Sub ReportFixedWidths()
    Dim small As Byte
    Dim port As Integer
    Dim counter As Long
    small = 127
    port = 32767
    counter = 1000000
    Debug.Print "Byte:", small, LenB(small)     ' 1 byte
    Debug.Print "Integer:", port, LenB(port)    ' 2 bytes
    Debug.Print "Long:", counter, LenB(counter) ' 4 bytes
End Sub
