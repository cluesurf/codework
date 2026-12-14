fn format_price(
    amount: Float64,
    *,
    currency: String = "USD",
    round_digits: Int = 2,
) -> String:
    var scale = Float64(10 ** round_digits)
    var rounded = Float64(Int(amount * scale + 0.5)) / scale
    return t"{currency} {rounded}"


fn main():
    print(format_price(19.95, currency="EUR"))
    # format_price(19.95, "EUR") fails at compile time because currency is keyword-only.
