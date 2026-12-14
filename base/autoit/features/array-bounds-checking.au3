Func ReadAt($nums, $index)
    If $index < 0 Or $index >= UBound($nums) Then
        Return SetError(1, 0, "Index out of bounds")
    EndIf
    Return $nums[$index]
EndFunc

Local $nums = [10, 20, 30]
ConsoleWrite(ReadAt($nums, 2) & @CRLF) ; 30
ConsoleWrite(ReadAt($nums, 5) & @CRLF) ; Index out of bounds (direct $nums[5] traps at runtime)
