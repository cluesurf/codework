Section "FixedWidth"
  ; Pack fixed-width Int8 (1B), UInt16 (2B), and Int64 (8B) via System plugin
  System::Call "*(&i1 127, &i2 65535, &i8 1000000000000) p .r0"
  System::Call "*$0(&i1 .r1, &i2 .r2, &i8 .r3)"
  System::Free $0
  DetailPrint "small=$1 (1B), port=$2 (2B), counter=$3 (8B)"
SectionEnd
