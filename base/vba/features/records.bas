Option Explicit

Public Type Book
    Title As String
    Pages As Long
End Type

Public Function SummarizeBook() As String
    Dim item As Book
    item.Title = "SICP"
    item.Pages = 657
    SummarizeBook = item.Title & " (" & CStr(item.Pages) & " pages)"
End Function
