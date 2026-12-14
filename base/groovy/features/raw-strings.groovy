// Dollar-slashy and slashy strings preserve backslashes verbatim without doubling.
String rawPath = $/C:\Users\ada\notes.txt/$
String slashyPath = /C:\Users\ada\notes.txt/

assert rawPath == 'C:\\Users\\ada\\notes.txt'
assert slashyPath == rawPath
assert rawPath.count('\\') == 3
println rawPath
