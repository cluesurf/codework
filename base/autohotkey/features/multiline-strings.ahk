#Requires AutoHotkey v2.0

address := "
(
Line 1
Line 2
)"

lines := StrSplit(address, "`n")
firstLine := lines[1]  ; "Line 1"
secondLine := lines[2] ; "Line 2"
