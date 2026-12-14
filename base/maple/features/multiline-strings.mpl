# Maple double-quoted string literals may span multiple source lines directly.
address := "Line 1
Line 2":

lines := StringTools:-Split(address, "\n"):
print(lines);       # ["Line 1", "Line 2"]
print(nops(lines)); # 2
