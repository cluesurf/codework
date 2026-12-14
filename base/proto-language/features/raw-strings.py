raw_path = r"C:\users\ada\notes.txt"

assert raw_path == "C:\\users\\ada\\notes.txt"
assert raw_path.count("\\") == 3
print(raw_path)
