Type Book
    title As String
    pages As Integer
End Type

Dim As Const Book sicp = Type("SICP", 657)
Dim As String summary = sicp.title & " (" & sicp.pages & " pages)"
Print summary
