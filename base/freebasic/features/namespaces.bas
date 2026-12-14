Namespace csv
    Function format(ByVal x As String) As String
        Return x & ","
    End Function
End Namespace

Namespace tsv
    Function format(ByVal x As String) As String
        Return x & Chr(9)
    End Function
End Namespace

Print csv.format("alpha")
Print tsv.format("alpha")
