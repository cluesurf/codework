def first_or_default(items : Array(T), fallback : T) : T forall T
  items.empty? ? fallback : items.first
end

puts first_or_default([10, 20], 0)
puts first_or_default([] of String, "none")
