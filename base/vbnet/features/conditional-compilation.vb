Imports System

Module Program
    Function PlatformSeparator() As String
#If WINDOWS Then
        Return "\"
#Else
        Return "/"
#End If
    End Function

    Sub Main()
        Console.WriteLine(PlatformSeparator())
    End Sub
End Module
