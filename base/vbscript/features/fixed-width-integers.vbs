Dim small, port, counter
small = CByte(127)           ' 8-bit unsigned Byte (1 byte)
port = CLng(65535)           ' 32-bit signed Long (4 bytes)
counter = CCur(1000000000000) ' 64-bit scaled Currency (8 bytes)
WScript.Echo TypeName(small) & ": " & small
WScript.Echo TypeName(port) & ": " & port
WScript.Echo TypeName(counter) & ": " & counter
