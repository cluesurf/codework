Option Explicit

Public Function PlatformSep() As String
#If Mac Then
    PlatformSep = "/"
#Else
    PlatformSep = "\"
#End If
End Function
