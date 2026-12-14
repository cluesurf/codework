# Parameterized generic signature verified with RBS + Steep (steep check):
# rbs_inline: enabled

#: [T] (Array[T], T) -> T
def first_or_default(items, fallback)
  items.empty? ? fallback : items.first
end

puts first_or_default([10, 20], 0)
puts first_or_default([], "none")
