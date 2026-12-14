Option Explicit
Option Base 1

Public Sub Main()
    ' Under Option Base 1, Vec(3) spans indices 1..3 (under Option Base 0 it spans 0..3)
    Dim Vec(3) As Long
    Vec(1) = 10
    Vec(2) = 20
    Vec(3) = 30
    Debug.Print LBound(Vec), Vec(1) ' 1  10
End Sub
