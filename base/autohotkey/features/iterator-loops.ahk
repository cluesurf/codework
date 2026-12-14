#Requires AutoHotkey v2.0

words := ["ant", "bear", "cat"]
totalLength := 0
for word in words {
    totalLength += StrLen(word)
}
; totalLength == 10
