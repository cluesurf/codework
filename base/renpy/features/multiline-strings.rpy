define address = """Line 1
Line 2"""

label start:
    $ lines = address.splitlines()
    "First: [lines[0]], Second: [lines[1]]"
    return
