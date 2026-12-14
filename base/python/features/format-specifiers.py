def format_row(label: str, value: float) -> str:
    row = f"{label:<6}={value:.2f}"
    return row


print(format_row("pi", 3.14159))
print(format_row("e", 2.71828))
