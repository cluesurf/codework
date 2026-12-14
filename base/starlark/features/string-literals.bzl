GREETING = "Hello, \"world\"\n"

def inspect_greeting():
    has_quotes = "\"world\"" in GREETING
    ends_with_newline = GREETING.endswith("\n")
    return (len(GREETING), has_quotes, ends_with_newline)

print(inspect_greeting())  # (15, True, True)
