Dim nums%(4)
nums%(0) = 3 : nums%(1) = 7 : nums%(2) = 8 : nums%(3) = 12 : nums%(4) = 5

Function FirstEven%(count%)
    For i% = 0 To count% - 1
        If (nums%(i%) Mod 2) = 0 Then Return nums%(i%)
    Next
    Return -1
End Function

Print FirstEven%(5) ; 8
