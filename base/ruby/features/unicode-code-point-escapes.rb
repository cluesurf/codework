badge = "\u03BB \u{1F680}"

puts badge
p badge.codepoints.map { |code| format("0x%04X", code) }
