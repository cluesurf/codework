def format_row(label, value):
    return "%-6s=%.2f" % (label, value)

row_pi = format_row("pi", 3.14159)
row_e = format_row("e", 2.71828)
print(row_pi)  # pi    =3.14
print(row_e)   # e     =2.72
