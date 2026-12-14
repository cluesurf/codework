rawPath = r"C:\users\ada\notes.txt"
escapedPath = "C:\\users\\ada\\notes.txt"

assert rawPath == escapedPath
assert len(rawPath) == 22
