Option Explicit

Public Function DisplayName(ByVal nickname As Variant) As String
    If IsNull(nickname) Then
        DisplayName = "guest"
    Else
        DisplayName = CStr(nickname)
    End If
End Function

Public Sub DemoNull()
    Dim nickname As Variant
    nickname = Null
    Debug.Print DisplayName(nickname) ' guest
End Sub
