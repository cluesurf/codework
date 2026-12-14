badge = "\u{03BB} \u{1F680}"

puts badge
puts badge.codepoints.map { |cp| "0x#{cp.to_s(16).upcase}" }
