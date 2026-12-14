Function FormatStatus
  Pop $1
  Pop $0
  StrCpy $2 "Hello, $0 ($1 unread)"
  Push $2
FunctionEnd

Section "Test"
  Push "Ada"
  Push 3
  Call FormatStatus
  Pop $0
  DetailPrint "$0"
SectionEnd
