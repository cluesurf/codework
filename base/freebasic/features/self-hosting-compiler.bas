' FreeBASIC's fbc compiler is self-hosted in FreeBASIC:
'   fbc -m fbc src/compiler/*.bas -x fbc-stage2
'   ./fbc-stage2 -m fbc src/compiler/*.bas -x fbc-stage3
Function filesIdentical(ByRef pathA As String, ByRef pathB As String) As Boolean
    Dim As Integer fa = FreeFile: If Open(pathA For Binary Access Read As #fa) <> 0 Then Return False
    Dim As Integer fb = FreeFile: If Open(pathB For Binary Access Read As #fb) <> 0 Then Close #fa: Return False
    Dim As Boolean same = (Lof(fa) = Lof(fb))
    While same AndAlso Not Eof(fa)
        Dim As UByte ba, bb: Get #fa, , ba: Get #fb, , bb
        same = (ba = bb)
    Wend
    Close #fa: Close #fb
    Return same
End Function

Print filesIdentical("fbc-stage2", "fbc-stage3")
