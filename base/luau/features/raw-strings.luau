--!strict
-- Long bracket strings preserve backslashes verbatim without escaping.
local rawPath = [[C:\users\ada\notes.txt]]

assert(rawPath == "C:\\users\\ada\\notes.txt")
print(rawPath)
