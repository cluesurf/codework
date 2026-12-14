Option Explicit

' VBA implicitly coerces numeric/Variant values across compatible types.
Public Function WalkDistance(ByVal meters As Double) As String
    WalkDistance = CStr(meters) & "m"
End Function

Public Sub DemoCoercion()
    Dim steps As Integer
    steps = 5
    Debug.Print WalkDistance(steps) ' implicit Integer -> Double -> "5m"
End Sub
