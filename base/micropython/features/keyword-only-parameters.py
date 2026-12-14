def format_price(amount, *, currency="USD", round_digits=2):
    pattern = "%." + str(round_digits) + "f"
    return f"{currency} {pattern % amount}"


print(format_price(19.95, currency="EUR"))
try:
    format_price(19.95, "EUR")
except TypeError as error:
    print("keyword-only error:", error)
