def format_price(amount, currency: "USD", round_digits: 2)
  format("%s %.#{round_digits}f", currency, amount)
end

puts format_price(19.95, currency: "EUR")

begin
  format_price(19.95, "EUR")
rescue ArgumentError => error
  puts error.message
end
