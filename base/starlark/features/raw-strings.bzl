RAW_PATH = r"C:\users\ada\notes.txt"
ESCAPED_PATH = "C:\\users\\ada\\notes.txt"

def verify_raw_path():
    return (RAW_PATH, RAW_PATH == ESCAPED_PATH)

print(verify_raw_path())  # ("C:\users\ada\notes.txt", True)
