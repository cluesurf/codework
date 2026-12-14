#Requires AutoHotkey v2.0
; Compile into a standalone Windows executable bundling the AutoHotkey runtime:
; Ahk2Exe.exe /in hello.ahk /out hello.exe /base AutoHotkey64.exe

Hello() {
    FileAppend("Hello, Ada!`n", "*")
}

Hello()
