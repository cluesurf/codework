Option Explicit

' VBA executes embedded inside a host COM application (such as Excel).
Public Function EvalInHost() As Long
    Dim result As Variant
    result = Application.Evaluate("6 * 7")
    EvalInHost = CLng(result) ' 42
End Function
