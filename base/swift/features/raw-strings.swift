let rawPath = #"C:\users\ada\notes.txt"#

print(rawPath)
print(rawPath.filter { $0 == "\\" }.count)
