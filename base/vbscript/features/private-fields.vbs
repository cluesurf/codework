Class SecretCounter
    Private count

    Private Sub Class_Initialize()
        count = 0
    End Sub

    Public Function NextValue()
        count = count + 1
        NextValue = count
    End Function
End Class

Dim counter
Set counter = New SecretCounter
WScript.Echo counter.NextValue() ' 1
WScript.Echo counter.NextValue() ' 2
