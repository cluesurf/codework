Option Strict On
Option Explicit On

Imports System
Imports System.Collections.Generic
Imports System.Text

Public Module Code
    Public Function CountWords(raw As Byte(), topN As Integer) As List(Of String)
        Dim counts As New Dictionary(Of String, Long)(StringComparer.Ordinal)
        Dim totalWords As Long = 0L
        Dim buffer As New StringBuilder()

        For i As Integer = 0 To raw.Length - 1
            Dim b As Byte = raw(i)
            If b >= 65 AndAlso b <= 90 Then
                buffer.Append(ChrW(b + 32))
            ElseIf b >= 97 AndAlso b <= 122 Then
                buffer.Append(ChrW(b))
            ElseIf buffer.Length > 0 Then
                Dim word As String = buffer.ToString()
                Dim current As Long = 0L
                counts.TryGetValue(word, current)
                counts(word) = current + 1L
                totalWords += 1L
                buffer.Clear()
            End If
        Next

        If buffer.Length > 0 Then
            Dim word As String = buffer.ToString()
            Dim current As Long = 0L
            counts.TryGetValue(word, current)
            counts(word) = current + 1L
            totalWords += 1L
        End If

        Dim entries As New List(Of KeyValuePair(Of String, Long))(counts)
        entries.Sort(Function(leftPair, rightPair)
                         Dim cmp As Integer = rightPair.Value.CompareTo(leftPair.Value)
                         If cmp <> 0 Then Return cmp
                         Return String.CompareOrdinal(leftPair.Key, rightPair.Key)
                     End Function)

        Dim lines As New List(Of String)()
        Dim limit As Integer = Math.Min(Math.Max(0, topN), entries.Count)
        For i As Integer = 0 To limit - 1
            lines.Add($"{entries(i).Key} {entries(i).Value}")
        Next
        lines.Add($"total {totalWords} unique {entries.Count}")
        Return lines
    End Function
End Module
