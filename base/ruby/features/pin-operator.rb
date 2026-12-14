def match_pinned(expected, pair)
  case pair
  in [^expected, value]
    value
  else
    "mismatch"
  end
end

puts match_pinned(42, [42, "ok"])
puts match_pinned(42, [99, "no"])
