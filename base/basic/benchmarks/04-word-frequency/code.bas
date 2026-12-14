' Word frequency counter with FNV-1a open-addressed hash table in BASIC (FreeBASIC)

Type WordEntry
    text As String
    count As Long
End Type

Function HashWord(ByRef word As String) As ULong
    Dim As ULong h = 2166136261u
    Dim As Long length = Len(word)
    For i As Long = 1 To length
        h = (h Xor Asc(word, i)) * 16777619u
    Next
    Return h
End Function

Sub SortWordEntries(entries() As WordEntry, ByVal total As Long)
    If total <= 1 Then Exit Sub
    Dim stackLo(0 To 63) As Long
    Dim stackHi(0 To 63) As Long
    Dim As Long top = 0
    stackLo(0) = 0
    stackHi(0) = total - 1

    Do While top >= 0
        Dim As Long lo = stackLo(top)
        Dim As Long hi = stackHi(top)
        top -= 1

        Do While lo < hi
            Dim As Long i = lo
            Dim As Long j = hi
            Dim As WordEntry pivot = entries((lo + hi) \ 2)

            Do While i <= j
                Do While entries(i).count > pivot.count OrElse (entries(i).count = pivot.count AndAlso entries(i).text < pivot.text)
                    i += 1
                Loop
                Do While entries(j).count < pivot.count OrElse (entries(j).count = pivot.count AndAlso entries(j).text > pivot.text)
                    j -= 1
                Loop
                If i <= j Then
                    Dim As WordEntry swapItem = entries(i)
                    entries(i) = entries(j)
                    entries(j) = swapItem
                    i += 1
                    j -= 1
                End If
            Loop

            If j - lo < hi - i Then
                If lo < j Then
                    top += 1
                    stackLo(top) = lo
                    stackHi(top) = j
                End If
                lo = i
            Else
                If i < hi Then
                    top += 1
                    stackLo(top) = i
                    stackHi(top) = hi
                End If
                hi = j
            End If
        Loop
    Loop
End Sub

Function CountWords(raw() As UByte, ByVal byteCount As Long, ByVal topN As Long) As String
    Dim As Long capacity = 131072
    Dim As ULong mask = capacity - 1
    Dim slots(0 To capacity - 1) As Long
    Dim entries() As WordEntry
    Dim As Long entryCap = 4096
    ReDim entries(0 To entryCap - 1)
    Dim As Long uniqueCount = 0
    Dim As Long totalWords = 0

    Dim As String current = ""
    For i As Long = 0 To byteCount
        Dim As Integer code = 0
        If i < byteCount Then code = raw(i)

        If code >= 65 AndAlso code <= 90 Then
            current &= Chr(code + 32)
        ElseIf code >= 97 AndAlso code <= 122 Then
            current &= Chr(code)
        ElseIf Len(current) > 0 Then
            totalWords += 1
            Dim As ULong idx = HashWord(current) And mask
            Do
                Dim As Long slot = slots(idx)
                If slot = 0 Then
                    If uniqueCount >= entryCap Then
                        entryCap *= 2
                        ReDim Preserve entries(0 To entryCap - 1)
                    End If
                    entries(uniqueCount).text = current
                    entries(uniqueCount).count = 1
                    uniqueCount += 1
                    slots(idx) = uniqueCount
                    Exit Do
                ElseIf entries(slot - 1).text = current Then
                    entries(slot - 1).count += 1
                    Exit Do
                End If
                idx = (idx + 1) And mask
            Loop
            current = ""
        End If
    Next

    If uniqueCount > 1 Then SortWordEntries(entries(), uniqueCount)

    Dim As Long limit = topN
    If limit < 0 Then limit = 0
    If limit > uniqueCount Then limit = uniqueCount

    Dim As String nlChar = Chr(10)
    Dim As String output = ""
    For i As Long = 0 To limit - 1
        output &= entries(i).text & " " & Str(entries(i).count) & nlChar
    Next
    output &= "total " & Str(totalWords) & " unique " & Str(uniqueCount)
    Return output
End Function
