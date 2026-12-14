Option Explicit

Public Function DisplayName(ByVal Nickname As Variant) As String
    If IsNull(Nickname) Then
        DisplayName = "guest"
    Else
        DisplayName = CStr(Nickname)
    End If
End Function

Public Sub Main()
    Dim Nickname As Variant
    Nickname = Null
    Debug.Print DisplayName(Nickname) ' guest
    Debug.Print DisplayName("")       ' (empty string, not Null)
End Sub
