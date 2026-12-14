default greeting = "Hello, \"world\"\n"

label start:
    $ ends_with_lf = greeting.endswith("\n")
    $ length = len(greeting)
    "Length [length], ends with LF: [ends_with_lf]"
    return
