Function ParseOctal%(text$)
    Local acc% = 0
    For i% = 1 To Len(text$)
        acc% = acc% * 8 + (Asc(Mid$(text$, i%, 1)) - 48)
    Next
    Return acc%
End Function

Local binVal% = %101010
Local octVal% = ParseOctal%("52")
Local hexVal% = $2A
Print (binVal% = 42 And octVal% = 42 And hexVal% = 42)
