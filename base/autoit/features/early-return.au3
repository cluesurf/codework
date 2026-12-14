Func FirstEven($nums)
    For $n In $nums
        If Mod($n, 2) = 0 Then
            Return $n
        EndIf
    Next
    Return -1
EndFunc

Local $a = [3, 7, 8, 10]
Local $b = [1, 3, 5]
ConsoleWrite(FirstEven($a) & ", " & FirstEven($b) & @CRLF) ; 8, -1
