def format_price(amount, *, currency = "USD", round_digits = 2):
    scale = 1
    for _ in range(round_digits):
        scale *= 10
    scaled = int(amount * scale + 0.5)
    whole = scaled // scale
    frac = str(scaled % scale)
    if round_digits == 0:
        return "%s %d" % (currency, whole)
    pad = "0" * (round_digits - len(frac))
    return "%s %d.%s%s" % (currency, whole, pad, frac)

# Passing "EUR" positionally as format_price(19.95, "EUR") fails with too many positional args.
print(format_price(19.95, currency = "EUR"))  # EUR 19.95
