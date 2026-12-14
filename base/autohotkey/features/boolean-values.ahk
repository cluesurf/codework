#Requires AutoHotkey v2.0

isReady := true
hasError := false
canProceed := isReady && !hasError ; true (1)
blocked := !isReady || hasError    ; false (0)
intTruthy := 1 ? true : false      ; true (booleans are 1/0 integers)
