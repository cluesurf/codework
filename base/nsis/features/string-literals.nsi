Section "StringLiterals"
  StrCpy $0 "Hello, $\"world$\"$\n"
  StrLen $1 $0
  DetailPrint "Greeting ($1 chars): $0"
SectionEnd
