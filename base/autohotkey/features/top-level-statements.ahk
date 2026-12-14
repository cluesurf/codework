#Requires AutoHotkey v2.0

; AutoHotkey executes top-level statements directly without a main function.
total := 6 * 7
FileAppend(total "`n", "*")
