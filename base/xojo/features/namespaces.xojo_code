Module Csv
  Public Function Format(x As String) As String
    Return "csv:" + x
  End Function
End Module

Module Tsv
  Public Function Format(x As String) As String
    Return "tsv:" + x
  End Function
End Module

Function FormatBoth(value As String) As String()
  Return Array(Csv.Format(value), Tsv.Format(value))
End Function
