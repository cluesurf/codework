Type Book
    Field title$
    Field pages%
End Type

Local b.Book = New Book
b\title$ = "SICP"
b\pages% = 657
Print b\title$ + " (" + Str$(b\pages%) + " pages)"
