Name "VersionEmbed"
OutFile "version-embed.exe"

Section "ReadEmbedded"
  InitPluginsDir
  File "/oname=$PLUGINSDIR\version.txt" "version.txt"
  FileOpen $0 "$PLUGINSDIR\version.txt" r
  FileRead $0 $1
  FileClose $0
  DetailPrint "Embedded version: $1"
SectionEnd
