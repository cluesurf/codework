Global $probeCount = 0

Func SafeDivides($divisor, $dividend)
    Return ($divisor <> 0) And (Mod($dividend, $divisor) = 0)
EndFunc

Func ProbeSideEffect()
    $probeCount += 1
    Return True
EndFunc

ConsoleWrite(SafeDivides(0, 10) & @CRLF)        ; False
ConsoleWrite((True Or ProbeSideEffect()) & @CRLF) ; True
ConsoleWrite($probeCount & @CRLF)               ; 0
