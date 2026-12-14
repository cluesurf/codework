Type WordItem
    Field text$
End Type

Function AddWord(s$)
    Local w.WordItem = New WordItem
    w\text$ = s$
End Function

AddWord("ant") : AddWord("bear") : AddWord("cat")
Local totalLen% = 0
For w.WordItem = Each WordItem
    totalLen% = totalLen% + Len(w\text$)
Next
Print totalLen% ; 10
