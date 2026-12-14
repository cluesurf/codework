def extract_usd(text)
  text.scan(/(?<=\$)\d+(?= USD)/)
end

p extract_usd("price $45 USD or €30 EUR")
p extract_usd("price $45 CAD")
