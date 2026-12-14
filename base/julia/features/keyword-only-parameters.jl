function format_price(amount::Float64; currency::String = "USD", round_digits::Int = 2)::String
    rounded = round(amount; digits = round_digits)
    return "$(currency) $(rounded)"
end

println(format_price(19.95; currency = "EUR"))

try
    format_price(19.95, "EUR")
catch error
    println("positional rejected -> ", typeof(error))
end
