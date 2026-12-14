#Requires AutoHotkey v2.0

slot := 10
sum := slot + 5
slot := "ten"
length := StrLen(slot)
; sum == 15, length == 3
