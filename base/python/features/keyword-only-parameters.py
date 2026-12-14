def format_price(
    amount: float,
    *,
    currency: str = "USD",
    round_digits: int = 2,
) -> str:
    return f"{currency} {amount:.{round_digits}f}"


print(format_price(19.95, currency="EUR"))
try:
    format_price(19.95, "EUR")  # type: ignore[misc]
except TypeError as error:
    print(f"rejected: {error}")
