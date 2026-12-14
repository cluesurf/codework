; makensis compiles instructions into NSIS bytecode executed by the embedded VM stub
Name "HelloBytecode"
OutFile "hello.exe"
SilentInstall silent

Section "Main"
  DetailPrint "Hello, Ada!"
SectionEnd
