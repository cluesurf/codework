Sub RecordSign(n, logList)
    If n > 0 Then
        logList.Add logList.Count, "pos"
    ElseIf n = 0 Then
        logList.Add logList.Count, "zero"
    Else
        logList.Add logList.Count, "neg"
    End If
End Sub

Dim logList
Set logList = CreateObject("Scripting.Dictionary")
RecordSign 4, logList
RecordSign 0, logList
RecordSign -2, logList
WScript.Echo Join(logList.Items(), ", ")
