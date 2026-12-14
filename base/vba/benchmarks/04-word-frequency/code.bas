Attribute VB_Name = "Code"
Option Explicit

Private Sub QuickSortEntries(ByRef words() As String, ByRef counts() As Long, ByVal lo As Long, ByVal hi As Long)
    Dim i As Long
    Dim j As Long
    Dim pivotCount As Long
    Dim pivotWord As String
    Dim tmpWord As String
    Dim tmpCount As Long

    i = lo
    j = hi
    pivotCount = counts((lo + hi) \ 2)
    pivotWord = words((lo + hi) \ 2)

    Do While i <= j
        Do While counts(i) > pivotCount Or (counts(i) = pivotCount And StrComp(words(i), pivotWord, vbBinaryCompare) < 0)
            i = i + 1
        Loop
        Do While counts(j) < pivotCount Or (counts(j) = pivotCount And StrComp(words(j), pivotWord, vbBinaryCompare) > 0)
            j = j - 1
        Loop
        If i <= j Then
            tmpWord = words(i): words(i) = words(j): words(j) = tmpWord
            tmpCount = counts(i): counts(i) = counts(j): counts(j) = tmpCount
            i = i + 1
            j = j - 1
        End If
    Loop

    If lo < j Then QuickSortEntries words, counts, lo, j
    If i < hi Then QuickSortEntries words, counts, i, hi
End Sub

Public Function CountWords(ByRef rawBytes() As Byte, ByVal topN As Long) As String
    Dim wordIndex As Collection
    Set wordIndex = New Collection

    Dim words() As String
    Dim counts() As Long
    Dim capacity As Long
    Dim uniqueCount As Long
    Dim totalWords As Long
    capacity = 1024
    ReDim words(1 To capacity)
    ReDim counts(1 To capacity)

    Dim current As String
    Dim i As Long
    Dim b As Byte
    Dim idx As Long

    For i = LBound(rawBytes) To UBound(rawBytes)
        b = rawBytes(i)
        If b >= 65 And b <= 90 Then
            current = current & Chr$(b + 32)
        ElseIf b >= 97 And b <= 122 Then
            current = current & Chr$(b)
        ElseIf Len(current) > 0 Then
            totalWords = totalWords + 1
            On Error Resume Next
            idx = 0
            idx = wordIndex("k:" & current)
            On Error GoTo 0
            If idx = 0 Then
                uniqueCount = uniqueCount + 1
                If uniqueCount > capacity Then
                    capacity = capacity * 2
                    ReDim Preserve words(1 To capacity)
                    ReDim Preserve counts(1 To capacity)
                End If
                words(uniqueCount) = current
                counts(uniqueCount) = 1
                wordIndex.Add uniqueCount, "k:" & current
            Else
                counts(idx) = counts(idx) + 1
            End If
            current = ""
        End If
    Next i

    If Len(current) > 0 Then
        totalWords = totalWords + 1
        On Error Resume Next
        idx = 0
        idx = wordIndex("k:" & current)
        On Error GoTo 0
        If idx = 0 Then
            uniqueCount = uniqueCount + 1
            If uniqueCount > capacity Then
                capacity = capacity * 2
                ReDim Preserve words(1 To capacity)
                ReDim Preserve counts(1 To capacity)
            End If
            words(uniqueCount) = current
            counts(uniqueCount) = 1
            wordIndex.Add uniqueCount, "k:" & current
        Else
            counts(idx) = counts(idx) + 1
        End If
    End If

    If uniqueCount > 1 Then
        QuickSortEntries words, counts, 1, uniqueCount
    End If

    Dim limit As Long
    limit = topN
    If limit < 0 Then limit = 0
    If limit > uniqueCount Then limit = uniqueCount

    Dim result As String
    For i = 1 To limit
        result = result & words(i) & " " & CStr(counts(i)) & vbLf
    Next i
    result = result & "total " & CStr(totalWords) & " unique " & CStr(uniqueCount)
    CountWords = result
End Function
