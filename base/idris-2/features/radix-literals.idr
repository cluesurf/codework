module RadixLiterals

binaryValue : Int
binaryValue = 0b101010

octalValue : Int
octalValue = 0o52

hexValue : Int
hexValue = 0x2A

allEqual : Bool
allEqual = binaryValue == octalValue && octalValue == hexValue && hexValue == 42
