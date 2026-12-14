!ifdef TARGET_WINDOWS
  !define PLATFORM_SEP "\"
!else
  !define PLATFORM_SEP "/"
!endif

Section "Separator"
  DetailPrint "Separator: ${PLATFORM_SEP}"
SectionEnd
