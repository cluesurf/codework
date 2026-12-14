Option Explicit

Public Type Metrics
    Count As Long
    Ratio As Double
    Active As Boolean
    Label As String
End Type

Public Sub DemoZeroInit()
    Dim m As Metrics
    Debug.Print m.Count, m.Ratio, m.Active, Len(m.Label) ' 0, 0, False, 0
End Sub
