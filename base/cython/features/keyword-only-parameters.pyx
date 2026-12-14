# cython: language_level=3

def format_price(double amount, *, str currency="USD", int round_digits=2):
    return f"{currency} {amount:.{round_digits}f}"


print(format_price(19.95, currency="EUR"))
try:
    format_price(19.95, "EUR")
except TypeError as error:
    print(f"rejected: {error}")
