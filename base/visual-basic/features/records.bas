Option Explicit

Public Type Book
    Title As String
    Pages As Long
End Type

Public Function FormatBook(ByRef Item As Book) As String
    FormatBook = Item.Title & " (" & CStr(Item.Pages) & " pages)"
End Function

Public Sub Main()
    Dim Manual As Book
    Manual.Title = "SICP"
    Manual.Pages = 657
    Debug.Print FormatBook(Manual) ' SICP (657 pages)
End Sub
