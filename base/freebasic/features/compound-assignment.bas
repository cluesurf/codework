Dim Shared As Integer callCounter = 0

Function getIndex() As Integer
    callCounter += 1
    Return 1
End Function

Sub bumpSlot(counts() As Integer, ByVal idxFn As Function() As Integer)
    counts(idxFn()) += 5
End Sub

Dim As Integer counts(0 To 2) = {10, 20, 30}
bumpSlot(counts(), @getIndex)
Print counts(1), callCounter
