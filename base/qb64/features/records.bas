Option _Explicit

Type Book
    title As String * 32
    pages As Long
End Type

Dim b As Book
b.title = "SICP"
b.pages = 657
Print RTrim$(b.title) + " (" + _Trim$(Str$(b.pages)) + " pages)"
End
