def reformat_date(iso_date)
  match = /\A(\d{4})-(\d{2})-(\d{2})\z/.match(iso_date)
  return nil unless match
  "#{match[2]}/#{match[3]}/#{match[1]}"
end

puts reformat_date("2026-12-13")
puts reformat_date("1999-01-05")
