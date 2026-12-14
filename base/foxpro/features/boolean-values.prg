LOCAL isReady, hasError
isReady = .T.
hasError = .F.
? isReady AND NOT hasError   && .T.
? (NOT isReady) OR hasError  && .F.
? VARTYPE(isReady)           && "L"
* IF 1 ... raises Error 107 (Operator/operand type mismatch)
