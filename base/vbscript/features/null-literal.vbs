Function DisplayName(nickname)
    If IsNull(nickname) Then
        DisplayName = "guest"
    Else
        DisplayName = nickname
    End If
End Function

Dim nickname
nickname = Null
WScript.Echo DisplayName(nickname) ' guest
WScript.Echo DisplayName("")       ' empty string is not Null
