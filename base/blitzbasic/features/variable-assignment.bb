Function UpdateScore%()
    Local score% = 10
    score% = score% + 15
    score% = 40
    Return score%
End Function

Print UpdateScore%() ; 40
