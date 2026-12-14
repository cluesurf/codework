Option _Explicit

Print PlatformSep$
End

Function PlatformSep$ ()
    $If WIN Then
        PlatformSep$ = "\"
    $Else
        PlatformSep$ = "/"
    $End If
End Function
