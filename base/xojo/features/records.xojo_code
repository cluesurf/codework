Class Book
  Private Property mTitle As String
  Private Property mPages As Integer

  Sub Constructor(title As String, pages As Integer)
    mTitle = title
    mPages = pages
  End Sub

  Function Summary() As String
    Return mTitle + " (" + mPages.ToString + " pages)"
  End Function
End Class

Function DescribeBook() As String
  Var sicp As New Book("SICP", 657)
  Return sicp.Summary()
End Function
